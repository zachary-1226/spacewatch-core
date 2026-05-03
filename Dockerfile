# 1. 基础镜像：选择最适合当前技术栈的官方轻量 Go 1.22 镜像
FROM golang:1.22-alpine

# 2. 工作目录：全局设定为 /app
WORKDIR /app

# 3. 安装必要的系统级依赖（如有特殊库需求，在 Alpine 中使用 apk）
RUN apk add --no-cache git gcc musl-dev

# 4. 依赖安装与缓存清理（拷贝 go.mod 和 go.sum 下载依赖）
COPY go.mod go.sum ./
RUN go mod download

# 5. 代码拷贝：将当前目录下的所有文件拷贝到 /app 目录下，保留 .git 历史
COPY . .

# 6. 网络与端口：暴露 9000 端口
EXPOSE 9000

# 7. 启动命令：确保服务绑定到 0.0.0.0而非 127.0.0.1
CMD ["go", "run", "cmd/spacewatch-api/core_server.go", "--web-address", "0.0.0.0:9000"]

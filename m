From: "shimmerjs" <shimmerjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel-watcher is broken on Darwin
Date: Sun, 11 Oct 2020 19:49:09 +0000
Message-ID: <65268.c706758552@nixpkgs.nixlore.dev>
In-Reply-To: <65268@nixpkgs.nixlore.dev>
References: <65268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65268#issuecomment-706758552
X-GitHub-Login: shimmerjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still broken for me on bazel-watcher-0.13.1 on OSX.  I tried enabling sandboxing per the linked PR and the build fails due to inability to bind to IPv4 and IPv6 localhosts:

```
building '/nix/store/va8x85zd32pnz0h6jkvwsyi0s0r2fkcg-bazel-watcher-0.13.1.drv'...
unpacking sources
unpacking source archive /nix/store/1dw90hj9j41w9rkbblljs7xwwn70g113-source
source root is source
patching sources
applying patch /nix/store/jh9xn6gchwxn479l63aqrhgv3cr43n4n-use-go-in-path.patch
patching file WORKSPACE
Hunk #1 succeeded at 72 (offset 11 lines).
configuring
no configure script, doing nothing
building
patching script interpreter paths in .
./release/release.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/smimdn17mp2ih6nfxwl78mswwdkmcm56-bash-4.4-p23/bin/bash"
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
INFO: Reading 'startup' options from /nix/store/aqxyciipajhj3ywq25icvbs8km693drb-bazel-rc: --server_javabase=/nix/store/n4xi57vd657v40mmmga8wp9vcp91xv9q-zulu11.2.3-jdk11.0.1
Server crashed during startup. Now printing /private/var/folders/ks/xncg97q12j9gszw89d6cr9140000gn/T/nix-build-bazel-watcher-0.13.1.drv-0/output/server/jvm.out
gRPC server failed to bind to IPv4 and IPv6 localhosts on port 0: [IPv4] Failed to bind
[IPv6] Failed to bind
com.google.devtools.build.lib.util.AbruptExitException: gRPC server failed to bind to IPv4 and IPv6 localhosts on port 0: [IPv4] Failed to bind
[IPv6] Failed to bind
        at com.google.devtools.build.lib.server.GrpcServerImpl.serve(GrpcServerImpl.java:467)
        at com.google.devtools.build.lib.runtime.BlazeRuntime.serverMain(BlazeRuntime.java:1077)
        at com.google.devtools.build.lib.runtime.BlazeRuntime.main(BlazeRuntime.java:769)
        at com.google.devtools.build.lib.bazel.Bazel.main(Bazel.java:84)
Caused by: java.io.IOException: Failed to bind
        at io.grpc.netty.NettyServer.start(NettyServer.java:251)
        at io.grpc.internal.ServerImpl.start(ServerImpl.java:177)
        at io.grpc.internal.ServerImpl.start(ServerImpl.java:85)
        at com.google.devtools.build.lib.server.GrpcServerImpl.serve(GrpcServerImpl.java:464)
        ... 3 more
Caused by: java.net.SocketException: Operation not permitted
        at java.base/sun.nio.ch.Net.bind0(Native Method)
        at java.base/sun.nio.ch.Net.bind(Net.java:461)
        at java.base/sun.nio.ch.Net.bind(Net.java:453)
        at java.base/sun.nio.ch.ServerSocketChannelImpl.bind(ServerSocketChannelImpl.java:227)
        at io.netty.channel.socket.nio.NioServerSocketChannel.doBind(NioServerSocketChannel.java:130)
        at io.netty.channel.AbstractChannel$AbstractUnsafe.bind(AbstractChannel.java:563)
        at io.netty.channel.DefaultChannelPipeline$HeadContext.bind(DefaultChannelPipeline.java:1332)
        at io.netty.channel.AbstractChannelHandlerContext.invokeBind(AbstractChannelHandlerContext.java:488)
        at io.netty.channel.AbstractChannelHandlerContext.bind(AbstractChannelHandlerContext.java:473)
        at io.netty.channel.DefaultChannelPipeline.bind(DefaultChannelPipeline.java:984)
        at io.netty.channel.AbstractChannel.bind(AbstractChannel.java:259)
        at io.netty.bootstrap.AbstractBootstrap$2.run(AbstractBootstrap.java:366)
        at io.netty.util.concurrent.AbstractEventExecutor.safeExecute(AbstractEventExecutor.java:163)
        at io.netty.util.concurrent.SingleThreadEventExecutor.runAllTasks(SingleThreadEventExecutor.java:404)
        at io.netty.channel.nio.NioEventLoop.run(NioEventLoop.java:495)
        at io.netty.util.concurrent.SingleThreadEventExecutor$5.run(SingleThreadEventExecutor.java:905)
        at io.netty.util.concurrent.FastThreadLocalRunnable.run(FastThreadLocalRunnable.java:30)
        at java.base/java.lang.Thread.run(Thread.java:834)
builder for '/nix/store/va8x85zd32pnz0h6jkvwsyi0s0r2fkcg-bazel-watcher-0.13.1.drv' failed with exit code 37
error: build of '/nix/store/1hf1pb3anv45h3k3d0pgsyclmxdnd6yy-vscode-1.49.3.drv', '/nix/store/va8x85zd32pnz0h6jkvwsyi0s0r2fkcg-bazel-watcher-0.13.1.drv' failed
```

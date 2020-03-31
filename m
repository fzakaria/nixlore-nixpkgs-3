From: "Siilwyn" <Siilwyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.1.3-1 goroutine abort on main start
Date: Tue, 31 Mar 2020 20:13:39 +0000
Message-ID: <60079.c606849857@nixpkgs.nixlore.dev>
In-Reply-To: <60079@nixpkgs.nixlore.dev>
References: <60079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60079#issuecomment-606849857
X-GitHub-Login: Siilwyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @GRBurst no problem, actually haven't used nixpkgs the last months. But out of curiosity booted up a fresh live Ubuntu 19.10 USB, installed everything and indeed got the same issue.

  Retry full output
```sh
(process:8207): Gtk-WARNING **: 20:04:37.806: Locale not supported by C library.
	Using the fallback 'C' locale.
Gtk-Message: 20:04:37.934: Failed to load module "canberra-gtk-module"
Gtk-Message: 20:04:37.935: Failed to load module "canberra-gtk-module"
SIGABRT: abort
PC=0x7fca77a7215a m=0 sigcode=18446744073709551610
signal arrived during cgo execution

goroutine 1 [syscall, locked to thread]:
runtime.cgocall(0xcf2010, 0xc0004e1630, 0xa63baa)
	/home/common/build/go-1.12.4/src/runtime/cgocall.go:128 +0x5b fp=0xc0004e1600 sp=0xc0004e15c8 pc=0x4c66bb
github.com/therecipe/qt/qml._Cfunc_QQmlApplicationEngine_Load(0x2ee3c20, 0x2df3550)
	_cgo_gotypes.go:929 +0x45 fp=0xc0004e1630 sp=0xc0004e1600 pc=0xaa2775
github.com/therecipe/qt/qml.(*QQmlApplicationEngine).Load.func1(0xc0000ca0f8, 0x105ffa0, 0xc00049e0b8)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/therecipe/qt/qml/qml-minimal.go:889 +0xb9 fp=0xc0004e1678 sp=0xc0004e1630 pc=0xaae9f9
github.com/therecipe/qt/qml.(*QQmlApplicationEngine).Load(0xc0000ca0f8, 0x105ffa0, 0xc00049e0b8)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/therecipe/qt/qml/qml-minimal.go:889 +0x5d fp=0xc0004e16a0 sp=0xc0004e1678 pc=0xaa8b1d
github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt.(*FrontendQt).qtExecute(0xc00014a300, 0xf482a0, 0xc00014a300, 0xc7c38b)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt/frontend.go:320 +0x441 fp=0xc0004e1758 sp=0xc0004e16a0 pc=0xb1c511
github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt.(*FrontendQt).Loop(0xc00014a300, 0x0, 0x0, 0x1, 0x1)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt/frontend.go:159 +0x6e fp=0xc0004e1788 sp=0xc0004e1758 pc=0xb1b0ee
main.run(0xc0003a0f00, 0xc0003a0f00, 0xc0001a3a3f)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/main.go:254 +0x1330 fp=0xc0004e1a40 sp=0xc0004e1788 pc=0xc7c420
github.com/urfave/cli.HandleAction(0xdb2cc0, 0xf4a348, 0xc0003a0f00, 0xc00039c7e0, 0x0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli/app.go:485 +0xc8 fp=0xc0004e1a68 sp=0xc0004e1a40 pc=0xc6aae8
github.com/urfave/cli.(*App).Run(0xc0000f4b60, 0xc0000b6190, 0x1, 0x1, 0x0, 0x0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli/app.go:259 +0x67a fp=0xc0004e1d78 sp=0xc0004e1a68 pc=0xc68b9a
main.main()
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/main.go:106 +0x530 fp=0xc0004e1f98 sp=0xc0004e1d78 pc=0xc7ade0
runtime.main()
	/home/common/build/go-1.12.4/src/runtime/proc.go:200 +0x20c fp=0xc0004e1fe0 sp=0xc0004e1f98 pc=0x4f24fc
runtime.goexit()
	/home/common/build/go-1.12.4/src/runtime/asm_amd64.s:1337 +0x1 fp=0xc0004e1fe8 sp=0xc0004e1fe0 pc=0x51e271

goroutine 19 [syscall]:
os/signal.signal_recv(0x0)
	/home/common/build/go-1.12.4/src/runtime/sigqueue.go:139 +0x9c
os/signal.loop()
	/home/common/build/go-1.12.4/src/os/signal/signal_unix.go:23 +0x22
created by os/signal.init.0
	/home/common/build/go-1.12.4/src/os/signal/signal_unix.go:29 +0x41

goroutine 20 [sleep]:
runtime.goparkunlock(...)
	/home/common/build/go-1.12.4/src/runtime/proc.go:307
time.Sleep(0xdf8475800)
	/home/common/build/go-1.12.4/src/runtime/time.go:105 +0x159
github.com/ProtonMail/go-pm-bridge-utils/config.watchLogFileSize.func1(0xc0003f6120, 0x2b, 0xc00039e7e0, 0x11)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/ProtonMail/go-pm-bridge-utils/config/logs.go:145 +0x30
created by github.com/ProtonMail/go-pm-bridge-utils/config.watchLogFileSize
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/ProtonMail/go-pm-bridge-utils/config/logs.go:143 +0x5d

goroutine 7 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/pkg/bridge.(*Bridge).watchBridgeOutdated(0xc0000c3c70)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/bridge/bridge.go:122 +0xb4
github.com/ProtonMail/Desktop-Bridge/pkg/bridge.newBridge.func1(0x10606a0, 0xc000397bc0, 0xc0000c3c70)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/bridge/bridge.go:69 +0x55
created by github.com/ProtonMail/Desktop-Bridge/pkg/bridge.newBridge
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/bridge/bridge.go:67 +0x159

goroutine 11 [sleep]:
runtime.goparkunlock(...)
	/home/common/build/go-1.12.4/src/runtime/proc.go:307
time.Sleep(0x34630b8a000)
	/home/common/build/go-1.12.4/src/runtime/time.go:105 +0x159
github.com/ProtonMail/Desktop-Bridge/pkg/bridge.(*Bridge).heartbeat(0xc0000c3c70)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/bridge/bridge.go:95 +0x44
created by github.com/ProtonMail/Desktop-Bridge/pkg/bridge.newBridge
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/bridge/bridge.go:78 +0x1bf

goroutine 9 [IO wait]:
internal/poll.runtime_pollWait(0x7fca7049d380, 0x72, 0xffffffffffffffff)
	/home/common/build/go-1.12.4/src/runtime/netpoll.go:182 +0x56
internal/poll.(*pollDesc).wait(0xc000206098, 0x72, 0x1400, 0x14ae, 0xffffffffffffffff)
	/home/common/build/go-1.12.4/src/internal/poll/fd_poll_runtime.go:87 +0x9b
internal/poll.(*pollDesc).waitRead(...)
	/home/common/build/go-1.12.4/src/internal/poll/fd_poll_runtime.go:92
internal/poll.(*FD).Read(0xc000206080, 0xc0000e7500, 0x14ae, 0x14ae, 0x0, 0x0, 0x0)
	/home/common/build/go-1.12.4/src/internal/poll/fd_unix.go:169 +0x19b
net.(*netFD).Read(0xc000206080, 0xc0000e7500, 0x14ae, 0x14ae, 0x203000, 0x0, 0xc000000033)
	/home/common/build/go-1.12.4/src/net/fd_unix.go:202 +0x4f
net.(*conn).Read(0xc0000ca0b8, 0xc0000e7500, 0x14ae, 0x14ae, 0x0, 0x0, 0x0)
	/home/common/build/go-1.12.4/src/net/net.go:177 +0x69
crypto/tls.(*atLeastReader).Read(0xc0002d3060, 0xc0000e7500, 0x14ae, 0x14ae, 0x2, 0xa, 0xc00007d938)
	/home/common/build/go-1.12.4/src/crypto/tls/conn.go:761 +0x60
bytes.(*Buffer).ReadFrom(0xc00009f058, 0x105f340, 0xc0002d3060, 0x4cd355, 0xdf4160, 0xe907a0)
	/home/common/build/go-1.12.4/src/bytes/buffer.go:207 +0xbd
crypto/tls.(*Conn).readFromUntil(0xc00009ee00, 0x1060840, 0xc0000ca0b8, 0x5, 0xc0000ca0b8, 0x203000)
	/home/common/build/go-1.12.4/src/crypto/tls/conn.go:783 +0xf8
crypto/tls.(*Conn).readRecordOrCCS(0xc00009ee00, 0xf4ac00, 0xc00009ef38, 0xc00007db88)
	/home/common/build/go-1.12.4/src/crypto/tls/conn.go:590 +0x125
crypto/tls.(*Conn).readRecord(...)
	/home/common/build/go-1.12.4/src/crypto/tls/conn.go:558
crypto/tls.(*Conn).Read(0xc00009ee00, 0xc00037c000, 0x1000, 0x1000, 0x0, 0x0, 0x0)
	/home/common/build/go-1.12.4/src/crypto/tls/conn.go:1236 +0x137
net/http.(*persistConn).Read(0xc0003dcb40, 0xc00037c000, 0x1000, 0x1000, 0xc00007dc88, 0x4c85d5, 0xc0000aca20)
	/home/common/build/go-1.12.4/src/net/http/transport.go:1524 +0x7b
bufio.(*Reader).fill(0xc00039d6e0)
	/home/common/build/go-1.12.4/src/bufio/bufio.go:100 +0x10f
bufio.(*Reader).Peek(0xc00039d6e0, 0x1, 0x0, 0x0, 0x1, 0xc000040100, 0x0)
	/home/common/build/go-1.12.4/src/bufio/bufio.go:138 +0x4f
net/http.(*persistConn).readLoop(0xc0003dcb40)
	/home/common/build/go-1.12.4/src/net/http/transport.go:1677 +0x1a3
created by net/http.(*Transport).dialConn
	/home/common/build/go-1.12.4/src/net/http/transport.go:1357 +0xae8

goroutine 10 [select]:
net/http.(*persistConn).writeLoop(0xc0003dcb40)
	/home/common/build/go-1.12.4/src/net/http/transport.go:1958 +0x113
created by net/http.(*Transport).dialConn
	/home/common/build/go-1.12.4/src/net/http/transport.go:1358 +0xb0d

goroutine 12 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/pkg/imap.(*imapBackend).watchCloseConnectionEvent(0xc00044bd60)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/imap/backend.go:83 +0xae
github.com/ProtonMail/Desktop-Bridge/pkg/imap.newIMAPBackend.func1(0x10606e0, 0xc000397bc0, 0xc00044bd60)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/imap/backend.go:71 +0x55
created by github.com/ProtonMail/Desktop-Bridge/pkg/imap.newIMAPBackend
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/imap/backend.go:69 +0x3ab

goroutine 13 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/pkg/imap.(*imapBackend).watchFirstSync(0xc00044bd60)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/imap/backend.go:108 +0xa6
github.com/ProtonMail/Desktop-Bridge/pkg/imap.newIMAPBackend.func2(0x10606e0, 0xc000397bc0, 0xc00044bd60)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/imap/backend.go:75 +0x55
created by github.com/ProtonMail/Desktop-Bridge/pkg/imap.newIMAPBackend
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/imap/backend.go:73 +0x3e7

goroutine 14 [IO wait]:
internal/poll.runtime_pollWait(0x7fca7049d110, 0x72, 0x0)
	/home/common/build/go-1.12.4/src/runtime/netpoll.go:182 +0x56
internal/poll.(*pollDesc).wait(0xc00055a018, 0x72, 0x0, 0x0, 0xed1bf9)
	/home/common/build/go-1.12.4/src/internal/poll/fd_poll_runtime.go:87 +0x9b
internal/poll.(*pollDesc).waitRead(...)
	/home/common/build/go-1.12.4/src/internal/poll/fd_poll_runtime.go:92
internal/poll.(*FD).Accept(0xc00055a000, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0)
	/home/common/build/go-1.12.4/src/internal/poll/fd_unix.go:384 +0x1ba
net.(*netFD).accept(0xc00055a000, 0xc000165bd8, 0x4cf249, 0xc000165be8)
	/home/common/build/go-1.12.4/src/net/fd_unix.go:238 +0x42
net.(*TCPListener).accept(0xc0000d6068, 0x30, 0x30, 0xe628c0)
	/home/common/build/go-1.12.4/src/net/tcpsock_posix.go:139 +0x32
net.(*TCPListener).AcceptTCP(0xc0000d6068, 0xc000059970, 0xc000059900, 0xc000034a80)
	/home/common/build/go-1.12.4/src/net/tcpsock.go:247 +0x48
net/http.tcpKeepAliveListener.Accept(0xc0000d6068, 0xf4acb8, 0xc000165c38, 0xc000165c30, 0x4cfad8)
	/home/common/build/go-1.12.4/src/net/http/server.go:3264 +0x2f
crypto/tls.(*listener).Accept(0xc00027cbc0, 0xe628c0, 0xc0004a0540, 0xdd7b60, 0x1938800)
	/home/common/build/go-1.12.4/src/crypto/tls/tls.go:62 +0x37
net/http.(*Server).Serve(0xc000550000, 0x108a060, 0xc00027cbc0, 0x0, 0x0)
	/home/common/build/go-1.12.4/src/net/http/server.go:2859 +0x22d
net/http.(*Server).ServeTLS(0xc000550000, 0x108ba20, 0xc0000d6068, 0xc0003f7890, 0x2f, 0xc0003f78f0, 0x2e, 0x108b0a0, 0xc0000d6068)
	/home/common/build/go-1.12.4/src/net/http/server.go:2924 +0x274
net/http.(*Server).ListenAndServeTLS(0xc000550000, 0xc0003f7890, 0x2f, 0xc0003f78f0, 0x2e, 0x0, 0x0)
	/home/common/build/go-1.12.4/src/net/http/server.go:3081 +0x169
github.com/ProtonMail/Desktop-Bridge/pkg/api.(*apiServer).ListenAndServe(0xc0002c59f0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/api/api.go:60 +0x232
main.run.func1(0xc000397bc0, 0xc0002c59f0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/main.go:242 +0x51
created by main.run
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/main.go:240 +0x1237

goroutine 15 [IO wait]:
internal/poll.runtime_pollWait(0x7fca7049d2b0, 0x72, 0x0)
	/home/common/build/go-1.12.4/src/runtime/netpoll.go:182 +0x56
internal/poll.(*pollDesc).wait(0xc000012018, 0x72, 0x0, 0x0, 0xed1bf9)
	/home/common/build/go-1.12.4/src/internal/poll/fd_poll_runtime.go:87 +0x9b
internal/poll.(*pollDesc).waitRead(...)
	/home/common/build/go-1.12.4/src/internal/poll/fd_poll_runtime.go:92
internal/poll.(*FD).Accept(0xc000012000, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0)
	/home/common/build/go-1.12.4/src/internal/poll/fd_unix.go:384 +0x1ba
net.(*netFD).accept(0xc000012000, 0xc00007fe58, 0xc00049c000, 0x260000000066d8de)
	/home/common/build/go-1.12.4/src/net/fd_unix.go:238 +0x42
net.(*TCPListener).accept(0xc0000ca0b0, 0xc00007fe00, 0xc00007fe08, 0x18)
	/home/common/build/go-1.12.4/src/net/tcpsock_posix.go:139 +0x32
net.(*TCPListener).Accept(0xc0000ca0b0, 0xf48f80, 0xc00044be00, 0x108b0a0, 0xc0000ca0b0)
	/home/common/build/go-1.12.4/src/net/tcpsock.go:260 +0x48
github.com/emersion/go-imap/server.(*Server).Serve(0xc00044be00, 0x108b0a0, 0xc0000ca0b0, 0x0, 0x0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:211 +0x1d1
github.com/emersion/go-imap/server.(*Server).ListenAndServe(0xc00044be00, 0x4, 0xc000071778)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:242 +0xdd
github.com/ProtonMail/Desktop-Bridge/pkg/imap.(*imapServer).ListenAndServe(0xc0002d2ee0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/imap/server.go:98 +0x111
main.run.func2(0xc000397bc0, 0xc0002d2ee0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/main.go:246 +0x51
created by main.run
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/main.go:244 +0x1269

goroutine 16 [IO wait]:
internal/poll.runtime_pollWait(0x7fca7049d1e0, 0x72, 0x0)
	/home/common/build/go-1.12.4/src/runtime/netpoll.go:182 +0x56
internal/poll.(*pollDesc).wait(0xc0004c2018, 0x72, 0x0, 0x0, 0xed1bf9)
	/home/common/build/go-1.12.4/src/internal/poll/fd_poll_runtime.go:87 +0x9b
internal/poll.(*pollDesc).waitRead(...)
	/home/common/build/go-1.12.4/src/internal/poll/fd_poll_runtime.go:92
internal/poll.(*FD).Accept(0xc0004c2000, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0)
	/home/common/build/go-1.12.4/src/internal/poll/fd_unix.go:384 +0x1ba
net.(*netFD).accept(0xc0004c2000, 0x0, 0x0, 0xc000327410)
	/home/common/build/go-1.12.4/src/net/fd_unix.go:238 +0x42
net.(*TCPListener).accept(0xc00049e000, 0x4ef90f, 0x8, 0xc0000d4000)
	/home/common/build/go-1.12.4/src/net/tcpsock_posix.go:139 +0x32
net.(*TCPListener).Accept(0xc00049e000, 0xf49078, 0xc000313550, 0x3, 0xc000327410)
	/home/common/build/go-1.12.4/src/net/tcpsock.go:260 +0x48
github.com/emersion/go-smtp.(*Server).Serve(0xc000313550, 0x108b0a0, 0xc00049e000, 0x0, 0x0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp/server.go:73 +0xc2
github.com/emersion/go-smtp.(*Server).ListenAndServe(0xc000313550, 0x4, 0xc000071f78)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp/server.go:139 +0xdc
github.com/ProtonMail/Desktop-Bridge/pkg/smtp.(*smtpServer).ListenAndServe(0xc0002d2f40)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/smtp/server.go:55 +0x110
main.run.func3(0xc000397bc0, 0xc0002d2f40)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/main.go:250 +0x51
created by main.run
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/main.go:248 +0x129b

goroutine 50 [select]:
github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt.(*FrontendQt).watchEvents(0xc00014a300)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt/frontend.go:178 +0x71c
github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt.(*FrontendQt).Loop.func1(0xc00014a300)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt/frontend.go:157 +0x58
created by github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt.(*FrontendQt).Loop
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/frontend/qt/frontend.go:155 +0x54

goroutine 25 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/pkg/imap.(*imapServer).monitorDisconnectedUsers(0xc0002d2ee0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/imap/server.go:118 +0x191
created by github.com/ProtonMail/Desktop-Bridge/pkg/imap.(*imapServer).ListenAndServe
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/imap/server.go:95 +0x54

goroutine 66 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/pkg/smtp.(*smtpServer).monitorDisconnectedUsers(0xc0002d2f40)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/smtp/server.go:78 +0x14a
created by github.com/ProtonMail/Desktop-Bridge/pkg/smtp.(*smtpServer).ListenAndServe
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/pkg/smtp/server.go:52 +0x54

goroutine 26 [chan receive]:
github.com/emersion/go-imap/server.(*Server).listenUpdates(0xc00044be00, 0x108b0a0, 0xc0000ca0b0)
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:298 +0xc8
created by github.com/emersion/go-imap/server.(*Server).Serve
	/home/common/gopath_new/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:208 +0x108

rax    0x0
rbx    0x6
rcx    0x7fca77a7215a
rdx    0x0
rdi    0x2
rsi    0x7ffcc5888bb0
rbp    0x7ffcc5888df8
rsp    0x7ffcc5888c28
r8     0x0
r9     0x7ffcc5888bb0
r10    0x8
r11    0x246
r12    0x2e8cfc0
r13    0x0
r14    0x2cd44f0
r15    0x0
rip    0x7fca77a7215a
rflags 0x246
cs     0x33
fs     0x0
gs     0x0
```

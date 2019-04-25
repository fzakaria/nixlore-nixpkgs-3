From: "Siilwyn" <Siilwyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.1.3-1 goroutine abort on main start
Date: Thu, 25 Apr 2019 17:28:10 +0000
Message-ID: <60079.c486765348@nixpkgs.nixlore.dev>
In-Reply-To: <60079@nixpkgs.nixlore.dev>
References: <60079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60079#issuecomment-486765348
X-GitHub-Login: Siilwyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate your help @GRBurst, I have gone through your steps but sadly get the same crash by the looks of it: `Locale not supported by C library. Using the fallback 'C' locale.`

Full output
```
(process:16624): Gtk-WARNING **: 19:26:03.463: Locale not supported by C library.
	Using the fallback 'C' locale.
SIGABRT: abort
PC=0x7f20c9cc6be0 m=0 sigcode=18446744073709551610
signal arrived during cgo execution

goroutine 1 [syscall, locked to thread]:
runtime.cgocall(0xbfe110, 0xc0001937a0, 0xa56106)
	/home/common/build/go-1.11.4/src/runtime/cgocall.go:128 +0x5e fp=0xc000193770 sp=0xc000193738 pc=0x4b613e
github.com/therecipe/qt/qml._Cfunc_QQmlApplicationEngine_Load(0x349d240, 0x34a7df0)
	_cgo_gotypes.go:890 +0x41 fp=0xc0001937a0 sp=0xc000193770 pc=0xa86a01
github.com/therecipe/qt/qml.(*QQmlApplicationEngine).Load.func1(0x349d240, 0x34a7df0)
	/home/common/gopath/src/github.com/therecipe/qt/qml/qml-minimal.go:787 +0x8f fp=0xc0001937d8 sp=0xc0001937a0 pc=0xa9262f
github.com/therecipe/qt/qml.(*QQmlApplicationEngine).Load(0xc0004a40a0, 0xed6380, 0xc0004a41c0)
	/home/common/gopath/src/github.com/therecipe/qt/qml/qml-minimal.go:787 +0x7c fp=0xc000193808 sp=0xc0001937d8 pc=0xa8c7fc
github.com/ProtonMail/Desktop-Bridge/frontend/qt.(*FrontendQt).qtExecute(0xc0002ac510, 0xe1b2f0, 0xc0002ac510, 0xc0003ce400)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/frontend/qt/frontend.go:291 +0x3c7 fp=0xc0001938d8 sp=0xc000193808 pc=0xafa797
github.com/ProtonMail/Desktop-Bridge/frontend/qt.(*FrontendQt).Loop(0xc0002ac510, 0xc0001939c8, 0x1)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/frontend/qt/frontend.go:193 +0x59 fp=0xc000193908 sp=0xc0001938d8 pc=0xaf9f89
main.main.func1(0xc0003883c0, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/main.go:257 +0x8bf fp=0xc000193b48 sp=0xc000193908 pc=0xb9952f
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli.HandleAction(0xcaaaa0, 0xe1d7b8, 0xc0003883c0, 0xc0003ce480, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli/app.go:485 +0xc8 fp=0xc000193b70 sp=0xc000193b48 pc=0x6245e8
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli.(*App).Run(0xc0000ceb60, 0xc00009a190, 0x1, 0x1, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli/app.go:259 +0x600 fp=0xc000193d80 sp=0xc000193b70 pc=0x622770
main.main()
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/main.go:273 +0x500 fp=0xc000193f98 sp=0xc000193d80 pc=0xb98880
runtime.main()
	/home/common/build/go-1.11.4/src/runtime/proc.go:201 +0x207 fp=0xc000193fe0 sp=0xc000193f98 pc=0x4e0e47
runtime.goexit()
	/home/common/build/go-1.11.4/src/runtime/asm_amd64.s:1333 +0x1 fp=0xc000193fe8 sp=0xc000193fe0 pc=0x50d711

goroutine 19 [syscall]:
os/signal.signal_recv(0x0)
	/home/common/build/go-1.11.4/src/runtime/sigqueue.go:139 +0x9c
os/signal.loop()
	/home/common/build/go-1.11.4/src/os/signal/signal_unix.go:23 +0x22
created by os/signal.init.0
	/home/common/build/go-1.11.4/src/os/signal/signal_unix.go:29 +0x41

goroutine 4 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/server.startSMTP(0xed52e0, 0xc0004a4010, 0xc000084780, 0xc000090660, 0xc0000904e0, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:150 +0x2d6
github.com/ProtonMail/Desktop-Bridge/server.Start(0x0, 0x0, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:173 +0x22b
created by main.main.func1
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/main.go:248 +0x7fd

goroutine 5 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/frontend/qt.(*FrontendQt).Loop.func1(0xc0002ac510)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/frontend/qt/frontend.go:136 +0x79
created by github.com/ProtonMail/Desktop-Bridge/frontend/qt.(*FrontendQt).Loop
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/frontend/qt/frontend.go:135 +0x3f

goroutine 7 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/backend.(*backend).waitForClose(0xc00044c3c0, 0xc000091f80)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/backend/backend.go:370 +0x74
created by github.com/ProtonMail/Desktop-Bridge/backend.New
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/backend/backend.go:118 +0x542

goroutine 8 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/server.startIMAP(0xed52c0, 0xc0004a8cd0, 0xc000084780, 0xc000090660, 0xc000090480, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:105 +0x786
created by github.com/ProtonMail/Desktop-Bridge/server.Start
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:172 +0x1e8

goroutine 9 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/server.monitorDisconnectedUsersSMTP(0xc0000b8370, 0xc0000904e0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:191 +0xf1
created by github.com/ProtonMail/Desktop-Bridge/server.startSMTP
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:111 +0x7c

goroutine 10 [IO wait]:
internal/poll.runtime_pollWait(0x7f20c251bbc0, 0x72, 0x0)
	/home/common/build/go-1.11.4/src/runtime/netpoll.go:173 +0x66
internal/poll.(*pollDesc).wait(0xc0001ac018, 0x72, 0xc0004cc200, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_poll_runtime.go:85 +0x9a
internal/poll.(*pollDesc).waitRead(0xc0001ac018, 0xffffffffffffff00, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_poll_runtime.go:90 +0x3d
internal/poll.(*FD).Accept(0xc0001ac000, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_unix.go:384 +0x1a0
net.(*netFD).accept(0xc0001ac000, 0x8, 0xc000060e58, 0x3)
	/home/common/build/go-1.11.4/src/net/fd_unix.go:238 +0x42
net.(*TCPListener).accept(0xc0004a4018, 0x4de232, 0xc000000008, 0xc0004cc1c0)
	/home/common/build/go-1.11.4/src/net/tcpsock_posix.go:139 +0x2e
net.(*TCPListener).Accept(0xc0004a4018, 0xe1c440, 0xc0000b8370, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/net/tcpsock.go:260 +0x47
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp.(*Server).Serve(0xc0000b8370, 0xedca80, 0xc0004a4018, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp/server.go:73 +0xc2
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp.(*Server).ListenAndServe(0xc0000b8370, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp/server.go:139 +0xac
github.com/ProtonMail/Desktop-Bridge/server.startSMTP.func2(0xc0000b8370, 0xc000090660, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:134 +0x2f
created by github.com/ProtonMail/Desktop-Bridge/server.startSMTP
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:133 +0x21a

goroutine 50 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/server.monitorDisconnectedUsersIMAP(0xc0000e61e0, 0xc000090480)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:177 +0x157
created by github.com/ProtonMail/Desktop-Bridge/server.startIMAP
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:29 +0x7f

goroutine 51 [IO wait]:
internal/poll.runtime_pollWait(0x7f20c251bd60, 0x72, 0x0)
	/home/common/build/go-1.11.4/src/runtime/netpoll.go:173 +0x66
internal/poll.(*pollDesc).wait(0xc00018a098, 0x72, 0xc0000ac000, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_poll_runtime.go:85 +0x9a
internal/poll.(*pollDesc).waitRead(0xc00018a098, 0xffffffffffffff00, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_poll_runtime.go:90 +0x3d
internal/poll.(*FD).Accept(0xc00018a080, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_unix.go:384 +0x1a0
net.(*netFD).accept(0xc00018a080, 0xe00000000000018, 0xc000065e18, 0xe5566cfbed723a9)
	/home/common/build/go-1.11.4/src/net/fd_unix.go:238 +0x42
net.(*TCPListener).accept(0xc0000a8028, 0xc000065ea0, 0xc000065ea8, 0x18)
	/home/common/build/go-1.11.4/src/net/tcpsock_posix.go:139 +0x2e
net.(*TCPListener).Accept(0xc0000a8028, 0xe1c348, 0xc0000e61e0, 0xedca80, 0xc0000a8028)
	/home/common/build/go-1.11.4/src/net/tcpsock.go:260 +0x47
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server.(*Server).Serve(0xc0000e61e0, 0xedca80, 0xc0000a8028, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:211 +0x1d4
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server.(*Server).ListenAndServe(0xc0000e61e0, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:242 +0xad
github.com/ProtonMail/Desktop-Bridge/server.startIMAP.func2(0xc0000e61e0, 0xc000090660, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:89 +0x2f
created by github.com/ProtonMail/Desktop-Bridge/server.startIMAP
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:88 +0x6b2

goroutine 52 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server.(*Server).listenUpdates(0xc0000e61e0, 0xedca80, 0xc0000a8028)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:298 +0xcb
created by github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server.(*Server).Serve
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:208 +0x108

rax    0x0
rbx    0x7fffdfe3b618
rcx    0x7f20c9cc6be0
rdx    0x0
rdi    0x2
rsi    0x7fffdfe3b3d0
rbp    0x7fffdfe3b7c0
rsp    0x7fffdfe3b448
r8     0x0
r9     0x7fffdfe3b3d0
r10    0x8
r11    0x246
r12    0x352bdd0
r13    0x0
r14    0x32c7dc0
r15    0x0
rip    0x7f20c9cc6be0
rflags 0x246
cs     0x33
fs     0x0
gs     0x0
```

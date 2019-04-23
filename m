From: "Siilwyn" <Siilwyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonmail-bridge 1.1.3-1 goroutine abort on main start
Date: Tue, 23 Apr 2019 08:53:48 +0000
Message-ID: <60079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60079
X-GitHub-Login: Siilwyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running `protonmail-bridge` from the CLI with e.g. `protonmail-bridge --help` or `protonmail-bridge -v` works however trying to start the 'main' functionality causes a crash.

### Steps to reproduce
```sh
nix-env -i protonmail-bridge
protonmail-bridge
```
  Full output
```sh
(process:7874): Gtk-WARNING **: 10:26:48.857: Locale not supported by C library.
	Using the fallback 'C' locale.
SIGABRT: abort
PC=0x7f9436a8fbe0 m=0 sigcode=18446744073709551610
signal arrived during cgo execution

goroutine 1 [syscall, locked to thread]:
runtime.cgocall(0xbfb010, 0xc0001b5758, 0xa53566)
	/home/common/build/go-1.11.4/src/runtime/cgocall.go:128 +0x5e fp=0xc0001b5728 sp=0xc0001b56f0 pc=0x4b613e
github.com/therecipe/qt/qml._Cfunc_QQmlApplicationEngine_Load(0x2e5d330, 0x2dc7270)
	_cgo_gotypes.go:890 +0x41 fp=0xc0001b5758 sp=0xc0001b5728 pc=0xa83e61
github.com/therecipe/qt/qml.(*QQmlApplicationEngine).Load.func1(0x2e5d330, 0x2dc7270)
	/home/common/gopath/src/github.com/therecipe/qt/qml/qml-minimal.go:787 +0x8f fp=0xc0001b5790 sp=0xc0001b5758 pc=0xa8fa8f
github.com/therecipe/qt/qml.(*QQmlApplicationEngine).Load(0xc0000a8100, 0xed2120, 0xc0000a8260)
	/home/common/gopath/src/github.com/therecipe/qt/qml/qml-minimal.go:787 +0x7c fp=0xc0001b57c0 sp=0xc0001b5790 pc=0xa89c5c
github.com/ProtonMail/Desktop-Bridge/frontend/qt.(*FrontendQt).qtExecute(0xc0002c4510, 0xe17990, 0xc0002c4510, 0xc0003d0400)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/frontend/qt/frontend.go:291 +0x3c7 fp=0xc0001b5890 sp=0xc0001b57c0 pc=0xaf7bf7
github.com/ProtonMail/Desktop-Bridge/frontend/qt.(*FrontendQt).Loop(0xc0002c4510, 0xc0001b5988, 0x1)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/frontend/qt/frontend.go:193 +0x59 fp=0xc0001b58c0 sp=0xc0001b5890 pc=0xaf73e9
main.main.func1(0xc0003a63c0, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/main.go:203 +0x8bf fp=0xc0001b5b48 sp=0xc0001b58c0 pc=0xb962bf
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli.HandleAction(0xca77c0, 0xe19e58, 0xc0003a63c0, 0xc0003d04e0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli/app.go:485 +0xc8 fp=0xc0001b5b70 sp=0xc0001b5b48 pc=0x624528
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli.(*App).Run(0xc0000ceb60, 0xc00009a190, 0x1, 0x1, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/urfave/cli/app.go:259 +0x600 fp=0xc0001b5d80 sp=0xc0001b5b70 pc=0x6226b0
main.main()
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/main.go:231 +0x4fb fp=0xc0001b5f98 sp=0xc0001b5d80 pc=0xb9562b
runtime.main()
	/home/common/build/go-1.11.4/src/runtime/proc.go:201 +0x207 fp=0xc0001b5fe0 sp=0xc0001b5f98 pc=0x4e0e47
runtime.goexit()
	/home/common/build/go-1.11.4/src/runtime/asm_amd64.s:1333 +0x1 fp=0xc0001b5fe8 sp=0xc0001b5fe0 pc=0x50d711

goroutine 19 [syscall]:
os/signal.signal_recv(0x0)
	/home/common/build/go-1.11.4/src/runtime/sigqueue.go:139 +0x9c
os/signal.loop()
	/home/common/build/go-1.11.4/src/os/signal/signal_unix.go:23 +0x22
created by os/signal.init.0
	/home/common/build/go-1.11.4/src/os/signal/signal_unix.go:29 +0x41

goroutine 4 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/server.startSmtp(0xed10a0, 0xc0004a6050, 0xc000418480, 0xc0004d4180, 0xc0004d40c0, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:153 +0x2d6
github.com/ProtonMail/Desktop-Bridge/server.Start(0x0, 0x0, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:175 +0x22b
created by main.main.func1
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/main.go:194 +0x7fd

goroutine 5 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/frontend/qt.(*FrontendQt).Loop.func1(0xc0002c4510)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/frontend/qt/frontend.go:136 +0x79
created by github.com/ProtonMail/Desktop-Bridge/frontend/qt.(*FrontendQt).Loop
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/frontend/qt/frontend.go:135 +0x3f

goroutine 6 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/backend.(*backend).waitForClose(0xc0004bc060, 0xc000091f20)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/backend/backend.go:367 +0x74
created by github.com/ProtonMail/Desktop-Bridge/backend.New
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/backend/backend.go:115 +0x542

goroutine 7 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/server.startImap(0xed1080, 0xc0004a4260, 0xc000418480, 0xc0004d4180, 0xc0004d4060, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:108 +0x716
created by github.com/ProtonMail/Desktop-Bridge/server.Start
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:174 +0x1e8

goroutine 8 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/server.monitorDisconnectedUsersSMTP(0xc0004b80b0, 0xc0004d40c0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:193 +0xf1
created by github.com/ProtonMail/Desktop-Bridge/server.startSmtp
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:114 +0x7c

goroutine 9 [IO wait]:
internal/poll.runtime_pollWait(0x7f94302bcbc0, 0x72, 0x0)
	/home/common/build/go-1.11.4/src/runtime/netpoll.go:173 +0x66
internal/poll.(*pollDesc).wait(0xc000102018, 0x72, 0xc00049a100, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_poll_runtime.go:85 +0x9a
internal/poll.(*pollDesc).waitRead(0xc000102018, 0xffffffffffffff00, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_poll_runtime.go:90 +0x3d
internal/poll.(*FD).Accept(0xc000102000, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_unix.go:384 +0x1a0
net.(*netFD).accept(0xc000102000, 0x0, 0xda6042, 0x3)
	/home/common/build/go-1.11.4/src/net/fd_unix.go:238 +0x42
net.(*TCPListener).accept(0xc0004a6058, 0x4de232, 0xc000000008, 0xc000032100)
	/home/common/build/go-1.11.4/src/net/tcpsock_posix.go:139 +0x2e
net.(*TCPListener).Accept(0xc0004a6058, 0xe18ae0, 0xc0004b80b0, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/net/tcpsock.go:260 +0x47
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp.(*Server).Serve(0xc0004b80b0, 0xed8800, 0xc0004a6058, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp/server.go:73 +0xc2
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp.(*Server).ListenAndServe(0xc0004b80b0, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-smtp/server.go:139 +0xac
github.com/ProtonMail/Desktop-Bridge/server.startSmtp.func2(0xc0004b80b0, 0xc0004d4180, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:137 +0x2f
created by github.com/ProtonMail/Desktop-Bridge/server.startSmtp
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:136 +0x21a

goroutine 52 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/server.monitorDisconnectedUsersIMAP(0xc0004c03c0, 0xc0004d4060)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:179 +0x157
created by github.com/ProtonMail/Desktop-Bridge/server.startImap
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:30 +0x7f

goroutine 53 [IO wait]:
internal/poll.runtime_pollWait(0x7f94302bcd60, 0x72, 0x0)
	/home/common/build/go-1.11.4/src/runtime/netpoll.go:173 +0x66
internal/poll.(*pollDesc).wait(0xc0002e2098, 0x72, 0xc000260000, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_poll_runtime.go:85 +0x9a
internal/poll.(*pollDesc).waitRead(0xc0002e2098, 0xffffffffffffff00, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_poll_runtime.go:90 +0x3d
internal/poll.(*FD).Accept(0xc0002e2080, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0)
	/home/common/build/go-1.11.4/src/internal/poll/fd_unix.go:384 +0x1a0
net.(*netFD).accept(0xc0002e2080, 0xa200000000000018, 0xc000065e18, 0xa208300c79f53cdf)
	/home/common/build/go-1.11.4/src/net/fd_unix.go:238 +0x42
net.(*TCPListener).accept(0xc00044c018, 0xc000065ea0, 0xc000065ea8, 0x18)
	/home/common/build/go-1.11.4/src/net/tcpsock_posix.go:139 +0x2e
net.(*TCPListener).Accept(0xc00044c018, 0xe189e8, 0xc0004c03c0, 0xed8800, 0xc00044c018)
	/home/common/build/go-1.11.4/src/net/tcpsock.go:260 +0x47
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server.(*Server).Serve(0xc0004c03c0, 0xed8800, 0xc00044c018, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:211 +0x1d4
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server.(*Server).ListenAndServe(0xc0004c03c0, 0x0, 0x0)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:242 +0xad
github.com/ProtonMail/Desktop-Bridge/server.startImap.func2(0xc0004c03c0, 0xc0004d4180, 0xc00002c180)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:92 +0x2f
created by github.com/ProtonMail/Desktop-Bridge/server.startImap
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/server/server.go:91 +0x642

goroutine 54 [chan receive]:
github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server.(*Server).listenUpdates(0xc0004c03c0, 0xed8800, 0xc00044c018)
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:298 +0xcb
created by github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server.(*Server).Serve
	/home/common/gopath/src/github.com/ProtonMail/Desktop-Bridge/vendor/github.com/emersion/go-imap/server/server.go:208 +0x108

rax    0x0
rbx    0x7ffe8a85b0d8
rcx    0x7f9436a8fbe0
rdx    0x0
rdi    0x2
rsi    0x7ffe8a85ae90
rbp    0x7ffe8a85b280
rsp    0x7ffe8a85af08
r8     0x0
r9     0x7ffe8a85ae90
r10    0x8
r11    0x246
r12    0x2ed4550
r13    0x0
r14    0x2c86380
r15    0x0
rip    0x7f9436a8fbe0
rflags 0x246
cs     0x33
fs     0x0
gs     0x0
```
## Technical details
```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.4-041904-generic, Ubuntu, 18.10 (Cosmic Cuttlefish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(siilwyn): `"nixpkgs-19.09pre175347.02bb5e35eae"`
 - nixpkgs: `/home/siilwyn/.nix-defexpr/channels/nixpkgs`
```
Relevant maintainers: @GRBurst @lightdiscord @aaronjanse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60079

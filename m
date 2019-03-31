From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: 0.22.0 doesn't build in Darwin sandbox
Date: Sun, 31 Mar 2019 12:09:17 +0000
Message-ID: <58558.c478336069@nixpkgs.nixlore.dev>
In-Reply-To: <58558@nixpkgs.nixlore.dev>
References: <58558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58558#issuecomment-478336069
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The timeout was caused by something that got blocked by the sandbox, I didn't change anything on the build machine. I can reproduce the timeout locally with https://github.com/NixOS/nixpkgs/commit/bd1eb2654ad551e9f60f6beed5459c646f513a29. Not sure what changed, but it got stuck in `gettimeofday()` loop for some reason.

```
$ nix-build -A bazel
configuring
fixing libtool script ./third_party/protobuf/3.6.1/ltmain.sh
fixing libtool script ./third_party/protobuf/3.6.1/third_party/googletest/googlemock/build-aux/ltmain.sh
fixing libtool script ./third_party/protobuf/3.6.1/third_party/googletest/googletest/build-aux/ltmain.sh
no configure script, doing nothing
preBuildPhase
building
...
```

```
$ log stream | grep 'sandboxd'
-bash-3.2$ sudo log stream | grep 'sandbox'
sandboxd: [com.apple.sandbox.reporting.violation] SandboxViolation: javac(54391) deny mach-lookup com.apple.system.notification_center
sandboxd: [com.apple.sandbox.reporting.violation] SandboxViolation: javac(54391) deny file-read-data /dev/autofs_nowait
sandboxd: [com.apple.sandbox.reporting.violation] SandboxViolation: javac(54391) deny mach-lookup com.apple.system.opendirectoryd.membership
sandboxd: [com.apple.sandbox.reporting.violation] SandboxViolation: javac(54391) deny mach-lookup com.apple.bsd.dirhelper
```

```
$ ps aux | grep java
nixbld1         54391   0.0  0.3  5963812  27648   ??  S     4:17PM   0:00.06 /nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5/bin/javac -version

$ dtruss -p 54391
dtrace: system integrity protection is on, some features will not be available
SYSCALL(args)            = return
gettimeofday(0x7000091D7AF8, 0x0, 0x0)           = 0 0
psynch_cvwait(0x7FA343D12968, 0x100000100, 0x0)          = -1 Err#316
gettimeofday(0x7000091D7AF8, 0x0, 0x0)           = 0 0
psynch_cvwait(0x7FA343D12968, 0x100000100, 0x0)          = -1 Err#316
gettimeofday(0x7000091D7AF8, 0x0, 0x0)           = 0 0
psynch_cvwait(0x7FA343D12968, 0x100000100, 0x0)          = -1 Err#316
gettimeofday(0x7000091D7AF8, 0x0, 0x0)           = 0 0
...
```

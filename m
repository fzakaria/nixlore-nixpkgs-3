From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt_misc support for cross compiling
Date: Mon, 08 Jan 2018 03:01:43 +0000
Message-ID: <33553.c355876482@nixpkgs.nixlore.dev>
In-Reply-To: <33553@nixpkgs.nixlore.dev>
References: <33553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33553#issuecomment-355876482
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was doing some more testing, and I seem to have run into some of the "brittle" parts of QEMU. I tried to build libuv, and while most tests succeed, a few fail due to unimplemented features in QEMU.

Most of the errors are caused by unimplemented syscall options, for example here QEMU is missing an implementation of `setsockopt(level=SOL_IPV6, optname=IPV6_MULTICAST_LOOP)`. This probably is missing from QEMU simply because nobody has needed it/gotten around to implement it (looking through the commit history, it seems that the few options for SOL_IPV6 that are implemented were added because someone wanted to make ping and traceroute work for IPv6).
```
not ok 297 - udp_options6
# exit code 6
# Output from process `udp_options6`:
# Unknown host QEMU_IFLA type: 43
# Unknown host QEMU_IFLA type: 43
# Unknown host QEMU_IFLA type: 43
# Unknown QEMU_IFLA_BR type 41
# Unknown QEMU_IFLA_BR type 42
# Unknown QEMU_IFLA_BR type 43
# Unknown QEMU_IFLA_BR type 44
# Unknown host QEMU_IFLA type: 43
# Unknown QEMU_IFLA_BR type 41
# Unknown QEMU_IFLA_BR type 42
# Unknown QEMU_IFLA_BR type 43
# Unknown QEMU_IFLA_BR type 44
# Unknown host QEMU_IFLA type: 43
# Unknown QEMU_IFLA_BRPORT type 28
# Unknown QEMU_IFLA_BRPORT type 27
# Unknown QEMU_IFLA_BRPORT type 30
# Unknown QEMU_IFLA_BRPORT type 29
# Unknown host QEMU_IFLA type: 43
# Unknown QEMU_IFLA_BRPORT type 28
# Unknown QEMU_IFLA_BRPORT type 27
# Unknown QEMU_IFLA_BRPORT type 30
# Unknown QEMU_IFLA_BRPORT type 29
# Unsupported setsockopt level=41 optname=19
# Unsupported setsockopt level=41 optname=19
# Unsupported setsockopt level=41 optname=19
# Unsupported setsockopt level=41 optname=19
# Assertion failed in test/test-udp-options.c on line 74: r == 0
# qemu: uncaught target signal 6 (Aborted) - core dumped
```

The other `Unknown QEMU_IFLA_*` warnings are also caused by missing implementations, but they do not seem to be as important (they don't appear to cause any syscalls to return errors).

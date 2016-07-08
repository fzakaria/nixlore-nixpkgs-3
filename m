From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 2.0.3 -> 2.1.0
Date: Fri, 08 Jul 2016 06:24:28 +0000
Message-ID: <16773.c231284719@nixpkgs.nixlore.dev>
In-Reply-To: <16773@nixpkgs.nixlore.dev>
References: <16773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16773#issuecomment-231284719
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It vomits several thousand lines and doesn't enlighten me at all, except that they use locking a lot right before the crash:

```
$ strace slack 2>&1 | tail -n 20
poll([{fd=19, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=19, revents=POLLOUT}])
writev(19, [{"\214\0\3\0\1\0\0\0\5\0\0\0", 12}, {NULL, 0}, {"", 0}], 3) = 12
poll([{fd=19, events=POLLIN}], 1, -1)   = 1 ([{fd=19, revents=POLLIN}])
recvmsg(19, {msg_name(0)=NULL, msg_iov(1)=[{"\1\0,\0\0\0\0\0\1\0\0\0\5\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", 4096}], msg_controllen=0, msg_flags=0}, 0) = 32
recvmsg(19, 0x7ffc224868c0, 0)          = -1 EAGAIN (Resource temporarily unavailable)
recvmsg(19, 0x7ffc224868c0, 0)          = -1 EAGAIN (Resource temporarily unavailable)
futex(0x7f613047f928, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f613047f928, FUTEX_WAKE_PRIVATE, 2147483647) = 0
poll([{fd=19, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=19, revents=POLLOUT}])
writev(19, [{"\214*\3\0\204\2\0\0\1\0\0\0", 12}, {NULL, 0}, {"", 0}], 3) = 12
poll([{fd=19, events=POLLIN}], 1, -1)   = 1 ([{fd=19, revents=POLLIN}])
recvmsg(19, {msg_name(0)=NULL, msg_iov(1)=[{"\1\0-\0\7\0\0\0008\306>\1\1\0\0\0\1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 60
recvmsg(19, 0x7ffc224867c0, 0)          = -1 EAGAIN (Resource temporarily unavailable)
recvmsg(19, 0x7ffc224867c0, 0)          = -1 EAGAIN (Resource temporarily unavailable)
futex(0x7f613047f928, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f613047f928, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f613047f928, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f613047f928, FUTEX_WAKE_PRIVATE, 2147483647) = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0xfffffffffffff983} ---
+++ killed by SIGSEGV +++
Segmentation fault
```

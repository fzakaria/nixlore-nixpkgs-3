From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go does not build
Date: Thu, 13 Jul 2017 20:24:19 +0000
Message-ID: <27357.c315191736@nixpkgs.nixlore.dev>
In-Reply-To: <27357@nixpkgs.nixlore.dev>
References: <27357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27357#issuecomment-315191736
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably depends on the build machine's kernel version: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=796246.
FWIW the same test also fails for me if `/proc/sys/vm/overcommit_memory`  is set to 2:

````
##### ../misc/cgo/testsanitizers
skipping msan tests: -fsanitize=memory not supported
==36567==ERROR: ThreadSanitizer failed to allocate 0xe0000000000 (15393162788864) bytes at address 20000000000 (errno: 12)
FATAL: ThreadSanitizer can not mmap the shadow memory
FATAL: Make sure to compile with -fPIE and to link with -pie (0xfffffffffffffff4, 0x020000000000).
exit status 1
FAIL: tsan.go
==36861==ERROR: ThreadSanitizer failed to allocate 0xe0000000000 (15393162788864) bytes at address 20000000000 (errno: 12)
FATAL: ThreadSanitizer can not mmap the shadow memory
FATAL: Make sure to compile with -fPIE and to link with -pie (0xfffffffffffffff4, 0x020000000000).
exit status 1
FAIL: tsan2.go
==37274==ERROR: ThreadSanitizer failed to allocate 0xe0000000000 (15393162788864) bytes at address 20000000000 (errno: 12)
FATAL: ThreadSanitizer can not mmap the shadow memory
FATAL: Make sure to compile with -fPIE and to link with -pie (0xfffffffffffffff4, 0x020000000000).
exit status 1
FAIL: tsan3.go
==37943==ERROR: ThreadSanitizer failed to allocate 0xe0000000000 (15393162788864) bytes at address 20000000000 (errno: 12)
FATAL: ThreadSanitizer can not mmap the shadow memory
FATAL: Make sure to compile with -fPIE and to link with -pie (0xfffffffffffffff4, 0x020000000000).
exit status 1
FAIL: tsan4.go
skipping remaining TSAN tests: GCC version 5 (older than 7)
2017/07/13 20:21:09 Failed: exit status 1
````

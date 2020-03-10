From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: 4.4.0 -> 4.5.0
Date: Tue, 10 Mar 2020 03:08:25 +0000
Message-ID: <82196.r371654026@nixpkgs.nixlore.dev>
In-Reply-To: <82196@nixpkgs.nixlore.dev>
References: <82196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82196#pullrequestreview-371654026
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not part of your PR, but cura isn't properly wrapped, it's picking up other python packages:
```
stat("/nix/store/6x1q7dfyqva4w3fh524ci9czx2i8bj4z-python3.8-sip-4.19.18/lib/python3.8/site-packages/sip.so", {st_mode=S_IFREG|0555, st_size=143416, ...}) = 0
openat(AT_FDCWD, "/nix/store/6x1q7dfyqva4w3fh524ci9czx2i8bj4z-python3.8-sip-4.19.18/lib/python3.8/site-packages/sip.so", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0`X\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=143416, ...}) = 0
mmap(NULL, 146064, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fcb219c0000
mmap(0x7fcb219c5000, 86016, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7fcb219c5000
mmap(0x7fcb219da000, 28672, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a000) = 0x7fcb219da000
mmap(0x7fcb219e1000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x20000) = 0x7fcb219e1000
close(3)                                = 0
mprotect(0x7fcb219e1000, 4096, PROT_READ) = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x20} ---
+++ killed by SIGSEGV (core dumped) +++
Segmentation fault (core dumped)
```
you can see that the python38 packages are being imported

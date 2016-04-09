From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ums 5.4.0 -> 6.2.2
Date: Sat, 09 Apr 2016 16:40:45 +0000
Message-ID: <14555.c207816752@nixpkgs.nixlore.dev>
In-Reply-To: <14555@nixpkgs.nixlore.dev>
References: <14555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14555#issuecomment-207816752
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be an issue with tsMuxer:

```
$ strace /nix/store/xhazwfmy2cxmfzhz4rlys11qsf76zs2l-ums-6.2.2/linux/tsMuxeR 
execve("/nix/store/xhazwfmy2cxmfzhz4rlys11qsf76zs2l-ums-6.2.2/linux/tsMuxeR", ["/nix/store/xhazwfmy2cxmfzhz4rlys"...], [/* 110 vars */]) = 0
strace: [ Process PID=12939 runs in 32 bit mode. ]
mmap(0xc80000, 4096, PROT_READ|PROT_WRITE|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0xc80000) = 0xc80000
readlink("/proc/self/exe", "/nix/store/xhazwfmy2cxmfzhz4rlys"..., 4096) = 67
mmap(0x8048000, 1290203, PROT_READ|PROT_WRITE|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x8048000
mprotect(0x8048000, 1290200, PROT_READ|PROT_EXEC) = 0
mmap(0x8183000, 8507, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0x13b000) = 0x8183000
mprotect(0x8183000, 8504, PROT_READ|PROT_WRITE) = 0
mmap(0x8186000, 91748, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x8186000
brk(0x819d000)                          = 0x8676000
open("/lib/ld-linux.so.2", O_RDONLY)    = -1 ENOENT (No such file or directory)
exit(127)                               = ?
+++ exited with 127 +++
```

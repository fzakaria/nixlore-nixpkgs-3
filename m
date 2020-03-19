From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvipng extremely slow
Date: Thu, 19 Mar 2020 08:47:12 +0000
Message-ID: <82923.c601058145@nixpkgs.nixlore.dev>
In-Reply-To: <82923@nixpkgs.nixlore.dev>
References: <82923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82923#issuecomment-601058145
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar on how to read `strace`, but here's the summary:

```
[pid 10619]      0.000007 +++ exited with 0 +++
     0.000002 --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=10619, si_uid=1000, si_status=0, si_utime=0, si_stime=1} ---
     0.000007 close(6)                  = 0
     0.000014 wait4(-1, NULL, 0, NULL)  = 10619
     0.000016 access("/home/jethro/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk", R_OK) = 0
     0.000019 stat("/home/jethro/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk", {st_mode=S_IFREG|0600, st_size=10652, ...}) = 0
     0.000019 openat(AT_FDCWD, "/home/jethro/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk", O_RDONLY) = 5
     0.000015 fstat(5, {st_mode=S_IFREG|0600, st_size=10652, ...}) = 0
     0.000012 mmap(NULL, 10652, PROT_READ, MAP_SHARED, 5, 0) = 0x7f526d53d000
     0.000122 lseek(3, 308, SEEK_SET)   = 308
     0.000021 brk(0xead000)             = 0xead000
     0.000046 brk(0xece000)             = 0xece000
     0.000047 openat(AT_FDCWD, "test.png", O_WRONLY|O_CREAT|O_TRUNC, 0666) = 6
     0.000048 fstat(6, {st_mode=S_IFREG|0644, st_size=0, ...}) = 0
     0.000023 brk(0xef3000)             = 0xef3000
     0.000014 brk(0xf23000)             = 0xf23000
     0.000595 write(6, "\211PNG\r\n\32\n\0\0\0\rIHDR\0\0\0\371\0\0\3\34\10\3\0\0\0\245\360\363"..., 1890) = 1890
     0.000020 close(6)                  = 0
     0.000058 write(1, "[1] ", 4)       = 4
     0.000188 write(1, "\n", 1)         = 1
     0.000025 munmap(0x7f526d53d000, 10652) = 0
     0.000019 close(5)                  = 0
     0.000015 munmap(0x7f526d540000, 8428) = 0
     0.000012 close(4)                  = 0
     0.000015 close(3)                  = 0
     0.000045 exit_group(0)             = ?
     0.000116 +++ exited with 0 +++
```

From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: htpasswd from thttpd segfaults
Date: Sun, 05 Nov 2017 19:01:14 +0000
Message-ID: <27990.c341996349@nixpkgs.nixlore.dev>
In-Reply-To: <27990@nixpkgs.nixlore.dev>
References: <27990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27990#issuecomment-341996349
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like htpasswd tries to open  `/proc/sys/crypto/fips_enabled` and then segfaults.

output of `strace htpasswd test test`:

```
...
write(4, "Re-type new password:", 21Re-type new password:)   = 21
read(4, "test\n", 4096)                 = 5
write(4, "\n", 1
)                       = 1
ioctl(4, SNDCTL_TMR_CONTINUE or TCSETSF, {B38400 opost isig icanon echo ...}) = 0
close(4)                                = 0
open("/proc/sys/crypto/fips_enabled", O_RDONLY) = -1 ENOENT (No such file or directory)
fstat(3, {st_mode=S_IFREG|0644, st_size=0, ...}) = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0xffffffff86caa140} ---
+++ killed by SIGSEGV +++
Segmentation fault
```

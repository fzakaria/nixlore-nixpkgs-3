From: "rhokue" <rhokue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: Sys.which function fails
Date: Thu, 04 Apr 2019 23:36:52 +0000
Message-ID: <58963.c480100164@nixpkgs.nixlore.dev>
In-Reply-To: <58963@nixpkgs.nixlore.dev>
References: <58963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480100164
X-GitHub-Login: rhokue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `strace` to debug:

```
$ strace -e execve -f R
> Sys.which("which")
strace: Process 13973 attached
[pid 13973] execve("/bin/sh", ["sh", "-c", "/nix/store/h0j0a5aq3yivkxz181ll2"...], 0x24a9e30 /* 87 vars */) = 0
strace: Process 13974 attached
[pid 13974] execve("/nix/store/h0j0a5aq3yivkxz181ll2sphqhm0si4c-which-2.21/bin/which", ["/nix/store/h0j0a5aq3yivkxz181ll2"..., "which"], 0x261d008 /* 88 vars */) = -1 ENOENT (No such file or directory)
[pid 13974] +++ exited with 127 +++
[pid 13973] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=13974, si_uid=1000, si_status=127, si_utime=0, si_stime=0} ---
[pid 13973] +++ exited with 127 +++
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=13973, si_uid=1000, si_status=127, si_utime=0, si_stime=0} ---
Error in system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE) :
  error in running command
```

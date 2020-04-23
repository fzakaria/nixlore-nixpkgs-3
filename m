From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Thu, 23 Apr 2020 14:19:51 +0000
Message-ID: <82422.c618422061@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-618422061
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try run
strace -f flatpak run --command=bash --share=network runtime/org.freedesktop.Platform/x86_64/19.08
It's stuck on loop of:
[pid 11591] fcntl(4, F_SETFD, FD_CLOEXEC) = 0
[pid 11591] fcntl(5, F_SETFD, FD_CLOEXEC) = 0
[pid 11591] fcntl(6, F_SETFD, FD_CLOEXEC) = 0
[pid 11591] fcntl(7, F_SETFD, FD_CLOEXEC) = 0
[pid 11591] fcntl(8, F_SETFD, FD_CLOEXEC) = 0
[pid 11591] fcntl(9, F_SETFD, FD_CLOEXEC) = 0
...
A bit more of log:

[pid 11233] clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLDstrace: Process 11234 attached
, child_tidptr=0x7f3c6975bbd0) = 11234
[pid 11234] set_robust_list(0x7f3c6975bbe0, 24 <unfinished ...>
[pid 11233] write(36, "\342+\0\0", 4 <unfinished ...>
[pid 11234] <... set_robust_list resumed>) = 0
[pid 11233] <... write resumed>)        = 4
[pid 11233] close(36)                   = 0
[pid 11233] exit_group(0 <unfinished ...>
[pid 11234] close(36 <unfinished ...>
[pid 11233] <... exit_group resumed>)   = ?
[pid 11234] <... close resumed>)        = 0
[pid 11234] fcntl(34, F_SETFD, FD_CLOEXEC) = 0
[pid 11234] openat(AT_FDCWD, "/dev/null", O_RDONLY) = 33
[pid 11234] dup2(33, 0)                 = 0
[pid 11234] close(33)                   = 0
[pid 11234] prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024*1024, rlim_max=1024*1024}) = 0
[pid 11234] fcntl(3, F_SETFD, FD_CLOEXEC) = 0
[pid 11234] fcntl(4, F_SETFD, FD_CLOEXEC) = 0
[pid 11233] +++ exited with 0 +++
[pid 11227] <... wait4 resumed>[{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 11233
[pid 11234] fcntl(5, F_SETFD, FD_CLOEXEC <unfinished ...>
[pid 11227] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=11233, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
[pid 11234] <... fcntl resumed>)        = 0
[pid 11227] read(33,  <unfinished ...>
[pid 11234] fcntl(6, F_SETFD, FD_CLOEXEC) = 0

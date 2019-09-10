From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Tue, 10 Sep 2019 03:52:25 +0000
Message-ID: <66601.c529757547@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-529757547
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to glmark2 + strace it hangs early here with nvidia while works fine intel
```
write(1, "[build] use-vbo=false:", 22)  = 22
recvmsg(3, {msg_namelen=0}, 0)          = -1 EAGAIN (Resource temporarily unavailable)
recvmsg(3, {msg_namelen=0}, 0)          = -1 EAGAIN (Resource temporarily unavailable)
lseek(11, 2883, SEEK_SET)               = 2883
lseek(11, 2883, SEEK_SET)               = 2883
lseek(11, 2883, SEEK_SET)               = 2883
getpid()                                = 3383
getpid()                                = 3383
getpid()                                = 3383
getpid()                                = 3383
getpid()                                = 3383
getpid()                                = 3383
sched_yield()                           = 0
poll([{fd=-1}], 1, -1)                  = ? ERESTART_RESTARTBLOCK (Interrupted by signal)
--- SIGWINCH {si_signo=SIGWINCH, si_code=SI_KERNEL} ---
restart_syscall(<... resuming interrupted poll ...>
```

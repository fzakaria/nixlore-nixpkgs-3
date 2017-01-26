From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes on first run
Date: Thu, 26 Jan 2017 15:19:59 +0000
Message-ID: <21148.c275414874@nixpkgs.nixlore.dev>
In-Reply-To: <21148@nixpkgs.nixlore.dev>
References: <21148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21148#issuecomment-275414874
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I have a better handle on this now. I think the proximate cause is Dropbox trying to `mmap` some file as `PROT_EXEC` when the filesystem is mounted `noexec`:
```
mmap(NULL, 4096, PROT_READ|PROT_WRITE|PROT_EXEC, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = -1 EPERM (Operation not permitted)
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
```
If `mmap` errors, it will leave the pointer at `NULL`; I suspect that Dropbox doesn't check for that condition. I can't figure out what it's trying to map, though!

@siddharthist Could you also post the contents of `/proc/mounts` so I could get some idea what filesystem might be the problem?

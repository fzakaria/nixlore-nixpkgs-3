From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Tue, 18 Dec 2018 15:50:39 +0000
Message-ID: <52439.c448267693@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-448267693
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying now with `openblas-0.3.4`.

Doesn't help: The tests hang for 15 hours already at 100% CPU, `strace` shows a loop of:

```
[pid  8658] rt_sigreturn({mask=[]})     = 64
[pid  8658] --- SIGSEGV {si_signo=SIGSEGV, si_code=SI_KERNEL, si_addr=0} ---
[pid  8658] rt_sigreturn({mask=[]})     = 64
[pid  8658] --- SIGSEGV {si_signo=SIGSEGV, si_code=SI_KERNEL, si_addr=0} ---
[pid  8658] rt_sigreturn({mask=[]})     = 64
[pid  8658] --- SIGSEGV {si_signo=SIGSEGV, si_code=SI_KERNEL, si_addr=0} ---
```

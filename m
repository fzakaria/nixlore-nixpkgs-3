From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: googleearth missing fontconfig
Date: Fri, 23 Sep 2016 18:34:42 +0000
Message-ID: <17956.c249269407@nixpkgs.nixlore.dev>
In-Reply-To: <17956@nixpkgs.nixlore.dev>
References: <17956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17956#issuecomment-249269407
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i manualy filled in LD_LIBRARY_PATH to get it to start, but it promptly crashes within ~3 seconds

```
mmap2(NULL, 266240, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xe72bd000
mmap2(NULL, 2147487744, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = -1 ENOMEM (Cannot allocate memory)
mmap2(NULL, 2147618816, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = -1 ENOMEM (Cannot allocate memory)
mmap2(NULL, 2147487744, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = -1 ENOMEM (Cannot allocate memory)
Fatal error in __driConfigOptions line 1, column 0: out of memory.
--- SIGABRT {si_signo=SIGABRT, si_code=SI_TKILL, si_pid=14206, si_uid=1000} ---
Google Earth has caught signal 6.
```

and it is a 32bit process, it is trying to blow 2gig of its 3gig address space the instant it starts

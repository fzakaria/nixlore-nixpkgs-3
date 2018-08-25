From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL packages on master branch segfaulting when ~/.drirc is missing
Date: Sat, 25 Aug 2018 12:11:43 +0000
Message-ID: <45620.c415965225@nixpkgs.nixlore.dev>
In-Reply-To: <45620@nixpkgs.nixlore.dev>
References: <45620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45620#issuecomment-415965225
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running strace against glxinfo I get at the end

```
openat(AT_FDCWD, "/home/addy/.drirc", O_RDONLY) = -1 ENOENT (No such file or directory)
--- SIGSEGV {si_signo=SIGSEGV, si_code=SI_KERNEL, si_addr=NULL} ---
+++ killed by SIGSEGV +++
```

After touching `~/.drirc`  glxinfo works.... oO

The issue with flightgear might be different, it still segfaults with that file present.

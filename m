From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Tue, 19 Sep 2017 06:56:56 +0000
Message-ID: <29254.c330447561@nixpkgs.nixlore.dev>
In-Reply-To: <29254@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#issuecomment-330447561
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried bumping xnu and got stuck with build error in coreutils (built as a stdenv dependency):
```
Undefined symbols for architecture x86_64:
  "_renameatx_np", referenced from:
      _renameat2 in libcoreutils.a(renameat2.o)
ld: symbol(s) not found for architecture x86_64
```
To fix that I've tried to bump Libsystem and Libc, but that didn't help.

Other possibility would be to supply bumped xnu only for valgrind. Not sure if that can work.

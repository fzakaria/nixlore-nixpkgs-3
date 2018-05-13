From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: remove liblapackWithAtlas dependency
Date: Sun, 13 May 2018 12:58:36 +0000
Message-ID: <40430.c388625034@nixpkgs.nixlore.dev>
In-Reply-To: <40430@nixpkgs.nixlore.dev>
References: <40430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40430#issuecomment-388625034
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "sources of truth" I used for dependencies are this page https://www-fourier.ujf-grenoble.fr/~parisse/giac_compile.html which tells nothing about either lapack or atlas, and the INSTALL file in the tarball which says:
> 2/ Get and install GMP, MPFR, FLTK 1.3.2, readline, optionnaly GSL,
lapack, atlas if you want to do numerical stuff, 
PARI 2.3 or above for advanced arithmetic, 
NTL for fast polynomial (see configuration compatible with giac below)

Hence my use of lapackWithAtlas

Honestly, I don't even know what lapack and atlas really are beyond "number crunching libraries". Besides, xcas still seems to work with this change. So if you have reasons to think lapack without atlas is better, then go ahead :)

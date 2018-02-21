From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross glibc retains references to static gcc
Date: Wed, 21 Feb 2018 13:14:18 +0000
Message-ID: <35251.c367321800@nixpkgs.nixlore.dev>
In-Reply-To: <35251@nixpkgs.nixlore.dev>
References: <35251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35251#issuecomment-367321800
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context for question on Scrt1.o: crt files are small (tiny! they're linked into all the things), usually defining a symbol or two .... for example on musl Scrt1 is a differently built crt1 with source like this:
https://git.musl-libc.org/cgit/musl/tree/crt/crt1.c

Hardly something you'd expect to retain the path of the compiler it was built with.  I wonder if that happens with glib 2.27 on non cross or other archs?

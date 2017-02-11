From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation: Override compile flags for a package
Date: Sat, 11 Feb 2017 18:52:51 +0000
Message-ID: <22668.c279167360@nixpkgs.nixlore.dev>
In-Reply-To: <22668@nixpkgs.nixlore.dev>
References: <22668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22668#issuecomment-279167360
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, you want CFLAGS instead of make flags, my bad. 
Just passing `CFLAGS` should be sufficient, however, it depends on how the configure script deals with it. 
Judging from their [script](http://git.suckless.org/dmenu/tree/config.mk) (if I get it correctly) they don't listen to what CFLAGS one passes. 

Our compiler listens to `NIX_CFLAGS_COMPILE`. If you pass your flags via that env var it should be passed along. Note that what you see during building, 
```
CFLAGS   = -std=c99 -pedantic -Wall -Os -I/usr/X11R6/include -I/usr/X11R6/include/freetype2 -D_BSD_SOURCE -D_XOPEN_SOURCE=700 -D_POSIX_C_SOURCE=200809L -DVERSION="4.6" -DXINERAMA
```
is before the compiler actually gets to work and thus incorrect.

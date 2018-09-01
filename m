From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.0.5 -> 3.1
Date: Sat, 01 Sep 2018 04:54:08 +0000
Message-ID: <45843.c417833055@nixpkgs.nixlore.dev>
In-Reply-To: <45843@nixpkgs.nixlore.dev>
References: <45843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45843#issuecomment-417833055
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji - Just out of curiosity, I took a look at the changelog, and I _think_ the backwards-incompatible changes won't affect anything here?  Specifically, they are:

> Compiling Bison now requires a C99 compiler---as announced during the
> release of Bison 3.0, five years ago.  Generated parsers do not require a
> C99 compiler.

Since this doesn't change requirements for generated parsers, and Nix provides a C99 compiler, this should have no effect.

> Support for DJGPP, which have been unmaintained and untested for years, is
> obsolete. Unless there is activity to revive it, the next release of Bison
> will have it removed.

From [here][dj], DJGPP is described as "a complete 32-bit C/C++ development system for Intel 80386 (and higher) PCs running DOS.", which is not supported by Nixpkgs, so this should also not have any effect.

Thoughts?

[dj]: http://www.delorie.com/djgpp/

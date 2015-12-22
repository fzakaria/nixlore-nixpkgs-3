From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2svg: 0.2.2 -> 0.2.3
Date: Tue, 22 Dec 2015 23:37:07 +0000
Message-ID: <11822.c166762654@nixpkgs.nixlore.dev>
In-Reply-To: <11822@nixpkgs.nixlore.dev>
References: <11822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11822#issuecomment-166762654
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, that _is_ quite strange. I played around with it and it seems related to the file timestamps. In particular if I do a `touch aclocal.m4 configure Makefile.in` in a `nix-shell -a pdf2svg` it builds just fine while it fails otherwise (on i686, for whatever reason it builds fine regardless on x86_64).

I created PR #11888 to fix the build. In the PR I simply added `autoreconfHook` as a dependency to force a regeneration of the autotool files.

By the way, thanks for the notice! I had indeed only tested this package on x86_64. I did not predict this interesting issue :-)

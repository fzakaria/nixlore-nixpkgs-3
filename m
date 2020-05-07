From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: tune generic-builder for more parallel build performance
Date: Thu, 07 May 2020 10:20:04 +0000
Message-ID: <86948.c625165493@nixpkgs.nixlore.dev>
In-Reply-To: <86948@nixpkgs.nixlore.dev>
References: <86948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86948#issuecomment-625165493
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just occurred to me that the change to the ghcWithPackages wrapper is unnecessary, because you can do the same thing in `~/.cabal/config`. Adding 

~~~
program-default-options
  ghc-options: -j16 +RTS -A64M -RTS
~~~~

there has the same effect -- at least if you're building with cabal-install. I'm pretty sure an identical mechanism exists for `stack`, too. So, on second thought I'd rather not introduce yet another location to configure default flags that's specific to Nixpkgs.

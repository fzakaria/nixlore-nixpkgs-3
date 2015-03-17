From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -u fails due to haskell-mtl
Date: Tue, 17 Mar 2015 11:50:21 +0000
Message-ID: <6840.c82300107@nixpkgs.nixlore.dev>
In-Reply-To: <6840@nixpkgs.nixlore.dev>
References: <6840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6840#issuecomment-82300107
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's hard to implement that properly, because mtl-2.2.x is broken when compiled with GHC 7.8.x, but paradoxically it works fine with older compilers, because transformers was not a core library back then. It also works fine with GHC 7.10.x, because that ships transformers 0.4.x. To express those pre-conditions, we'd have to figure out under exactly which circumstances a package can be built and add an appropriate meta.broken attribute. Now, I could do this manually for mtl, I suppose, but there's dozens of packages that run into these kinds of problems. There's no way to maintain all that information manually.

Anyway, I can commit a fix that solves this particular issue with `mtl` to help out @jmcloughlin. My recommendation is, though. to migrate to `ghcWithPackges` instead of relying on `ghc-wrapper`.

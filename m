From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Thu, 28 Feb 2019 23:47:17 +0000
Message-ID: <52255.c468485577@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-468485577
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just pushed https://github.com/nh2/nixpkgs/tree/ghc-dwarf-19.03 but it's still building, so not sure yet if it works.

I've built `stack` with it now, so the rebase worked. I also pushed it to the `static-haskell-nix` cachix (commit d9bda1fed6ed5041242ea9e7917583a255c4e9b4, build command was `nix-build $(NIX_PATH=nixpkgs=. nix-instantiate -E 'with (import <nixpkgs> {}); haskell.packages.dwarf.ghc863.stack')`).

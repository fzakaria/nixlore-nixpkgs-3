From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Wed, 26 Sep 2018 16:36:18 +0000
Message-ID: <46453.c424785181@nixpkgs.nixlore.dev>
In-Reply-To: <46453@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#issuecomment-424785181
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use shellFor but run `nix-shell -p 'haskellPackages.ghcWithHoogle(p: with p; [netlink optparse-applicative])'` instead and for that usecase, the PR doesn't help. Maybe I should try to use shellFor instead but as a newcomer to both haskell and nix+haskell I must say the experience was pretty terrible so. It seems like nix haskell backend doesn't necessarily provide ghc/wrap binaries as python do leading to problems as in https://github.com/NixOS/nixpkgs/issues/47135. I hope this PR can be the base that solves these problem (it may also be orthogonal, I don't have the skill to judge the PR)

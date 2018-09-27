From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Thu, 27 Sep 2018 05:23:55 +0000
Message-ID: <46453.c424962812@nixpkgs.nixlore.dev>
In-Reply-To: <46453@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#issuecomment-424962812
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco depending on how you enter your haskell nix-shell, you may need to export some haskell variables yourself see https://github.com/domenkozar/hie-nix/issues/27. I think this PR solves it for shellFor but there are several ways to enter such a shell but it doesn't solve the problem for  `nix-shell -p 'haskellPackages.ghcWithHoogle(p: with p; [netlink optparse-applicative])`

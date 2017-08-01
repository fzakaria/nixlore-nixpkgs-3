From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell infra: Misc cleanups
Date: Tue, 01 Aug 2017 17:26:14 +0000
Message-ID: <27840.r53574096@nixpkgs.nixlore.dev>
In-Reply-To: <27840@nixpkgs.nixlore.dev>
References: <27840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27840#pullrequestreview-53574096
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With that patch applied, I get errors trying to evaluate Nixpkgs:

~~~~
❯ nix-env -qaP --show-trace
error: while evaluating the attribute ‘haskellPackages.callPackage’ at /home/simons/.config/nixpkgs/config.nix:168:5:
while evaluating the attribute ‘haskellPackages.override’ at /home/simons/.nix-defexpr/pkgs/top-level/all-packages.nix:5548:3:
while evaluating the attribute ‘packages.ghc802.override’ at /home/simons/.nix-defexpr/pkgs/top-level/haskell-packages.nix:162:5:
while evaluating ‘callPackageWith’ at /home/simons/.nix-defexpr/lib/customisation.nix:113:35, called from /home/simons/.nix-defexpr/pkgs/top-level/haskell-packages.nix:162:14:
while evaluating ‘makeOverridable’ at /home/simons/.nix-defexpr/lib/customisation.nix:72:24, called from /home/simons/.nix-defexpr/lib/customisation.nix:117:8:
undefined variable ‘callPackage’ at /home/simons/.nix-defexpr/pkgs/development/haskell-modules/default.nix:15:21
~~~~

Did you actually test this patch?

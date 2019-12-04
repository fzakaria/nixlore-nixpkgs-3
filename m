From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-linter: init at 2019-04-26
Date: Wed, 04 Dec 2019 23:56:58 +0000
Message-ID: <74977.c561900150@nixpkgs.nixlore.dev>
In-Reply-To: <74977@nixpkgs.nixlore.dev>
References: <74977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74977#issuecomment-561900150
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak thanks for reviewing, this expression uses haskellPackages `mkDerivation` which sets ghc platforms by default
https://github.com/NixOS/nixpkgs/blob/a2f9bcd1328de9c043d7425e45d06fc05e0b7929/pkgs/development/haskell-modules/generic-builder.nix#L43
you can check it with `nix eval -f . "pkgs.nix-linter.meta.platforms"`

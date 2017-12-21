From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Thu, 21 Dec 2017 20:09:08 +0000
Message-ID: <32947.rc158367679@nixpkgs.nixlore.dev>
In-Reply-To: <32947.patch.961907de4748@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev> <32947.patch.961907de4748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#discussion_r158367679
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/initial-packages.nix b/pkgs/development/haskell-modules/initial-packages.nix
> @@ -0,0 +1,2 @@
> +args@{ pkgs, stdenv, callPackage }: self:
> +  (import ./hackage-packages.nix args self) // (import ./hie-packages.nix args self)

Please reverse the order of that set update to make sure that no entry in hie-packages can ever replace an entry of the same name in hackage-packages.

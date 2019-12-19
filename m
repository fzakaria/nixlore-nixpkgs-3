From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.dhall_1_28_0 and spago
Date: Thu, 19 Dec 2019 09:14:59 +0000
Message-ID: <75931.rc359755512@nixpkgs.nixlore.dev>
In-Reply-To: <75931@nixpkgs.nixlore.dev>
References: <75931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75931#discussion_r359755512
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/purescript/spago/default.nix b/pkgs/development/tools/purescript/spago/default.nix
> @@ -18,6 +18,7 @@ mkDerivation {
>      rev = "a4679880402ead320f8be2f091b25d30e27b62df";
>      fetchSubmodules = true;
>    };
> +  patches = [ ./spago-0.12.1-dhall-1.28.0.patch ];

This file is generated with `cabal2nix`.

Could you instead add these patches to `pkgs/developement/haskell/configuration-common.nix`?

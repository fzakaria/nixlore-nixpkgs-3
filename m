From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskell generic-builder: Use strictDeps always
Date: Mon, 25 Jun 2018 20:26:33 +0000
Message-ID: <41420.rc197930520@nixpkgs.nixlore.dev>
In-Reply-To: <41420.patch.9ed54a38bd9f@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev> <41420.patch.9ed54a38bd9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420#discussion_r197930520
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1025,7 +1025,7 @@ self: super: {
>  
>    # The test suite does not know how to find the 'alex' binary.
>    alex = overrideCabal super.alex (drv: {
> -    testSystemDepends = (drv.testSystemDepends or []) ++ [pkgs.which];
> +    testToolDepends = (drv.testSystemDepends or []) ++ [ buildPackages.which ];

This should be drv.testToolDepends

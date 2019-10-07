From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix barbly
Date: Mon, 07 Oct 2019 11:33:27 +0000
Message-ID: <70222.rc331969495@nixpkgs.nixlore.dev>
In-Reply-To: <70222.patch.8cb29d4cf94b@nixpkgs.nixlore.dev>
References: <70222@nixpkgs.nixlore.dev> <70222.patch.8cb29d4cf94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70222#discussion_r331969495
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -145,6 +145,10 @@ self: super: {
>      then addBuildDepend super.halive pkgs.darwin.apple_sdk.frameworks.AppKit
>      else super.halive;
>  
> +  barbly = if pkgs.stdenv.isDarwin
> +    then addBuildDepend super.barbly pkgs.darwin.apple_sdk.frameworks.AppKit
> +    else super.barbly;

The change to `configuration-hackage2nix.yaml` suggests that `barbly` is not supported on platforms other than Darwin. Therefore, I believe the if-then-else conditional to be unnecessary here. If `barbly` is built, then it's necessarily for a Darwin target, so just add that framework unconditionally, IMHO.

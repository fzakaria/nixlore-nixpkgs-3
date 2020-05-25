From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] haskell: Fix developPackage ignoring extend
Date: Mon, 25 May 2020 00:59:32 +0000
Message-ID: <88841.rc429695002@nixpkgs.nixlore.dev>
In-Reply-To: <88841.patch.e44c54e0f3ad@nixpkgs.nixlore.dev>
References: <88841@nixpkgs.nixlore.dev> <88841.patch.e44c54e0f3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88841#discussion_r429695002
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -235,12 +231,14 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> -      let drv =
> -        (extensible-self.extend
> -           (pkgs.lib.composeExtensions
> -              (self.packageSourceOverrides source-overrides)
> -              overrides))
> -        .callCabal2nix name root {};
> +      let
> +        extendFix' = f: fixed: fix' (extends f fixed.__unfix__);

Would you be able to add a comment here on what `extendFix'` is doing?  It is not immediately obvious to me what it is doing, or why it would be needed?

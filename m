From: "Aver1y" <Aver1y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] haskell: Fix developPackage ignoring extend
Date: Mon, 25 May 2020 02:01:08 +0000
Message-ID: <88841.rc429703786@nixpkgs.nixlore.dev>
In-Reply-To: <88841.rc429695002@nixpkgs.nixlore.dev>
References: <88841@nixpkgs.nixlore.dev> <88841.rc429695002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88841#discussion_r429703786
X-GitHub-Login: Aver1y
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

> We would like to call `extend` on `self`, but that is not available. However for fixed points that were taken using `fix'` we can get the same effect by calling `extends` on the `__unfix__` attribute and taking the fixed point again.

Would that be OK?

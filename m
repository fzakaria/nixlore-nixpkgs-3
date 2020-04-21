From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.stylish-haskell: fix broken dependencies
Date: Tue, 21 Apr 2020 10:37:26 +0000
Message-ID: <85656.rc412071482@nixpkgs.nixlore.dev>
In-Reply-To: <85656.patch.dd1f0a1518ef@nixpkgs.nixlore.dev>
References: <85656@nixpkgs.nixlore.dev> <85656.patch.dd1f0a1518ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85656#discussion_r412071482
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1421,6 +1421,16 @@ self: super: {
> [...]
>  
> +  # HsYAML-aeson depends on a more modern version of HsYAML than the one
> +  # available in stackage's LTS 14.23
> +  HsYAML-aeson = unmarkBroken (super.HsYAML-aeson.override {
> +    HsYAML = self.HsYAML_0_2_1_0;
> +  });
> +
> +  stylish-haskell = (unmarkBroken super.stylish-haskell).override {

Unstead of using `unmarkBroken`, it is easier just to edit `pkgs/development/haskell-modules/hackage-packages.nix` and mark the two derivations as not broken.  (Be sure to also remove the line setting the Hydra platforms as well.)

Note that this shouldn't be done on `master`, but the released branches don't get updates from Hackage anymore, so it is fine to directly edit those files.

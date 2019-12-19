From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.dhall_1_28_0 and spago
Date: Thu, 19 Dec 2019 09:14:16 +0000
Message-ID: <75931.rc359755148@nixpkgs.nixlore.dev>
In-Reply-To: <75931.patch.669e9b5cea36@nixpkgs.nixlore.dev>
References: <75931@nixpkgs.nixlore.dev> <75931.patch.669e9b5cea36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75931#discussion_r359755148
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -637,6 +637,18 @@ self: super: builtins.intersectAttrs super {
>    cairo = addBuildTool super.cairo self.buildHaskellPackages.gtk2hs-buildtools;
>    pango = disableHardening (addBuildTool super.pango self.buildHaskellPackages.gtk2hs-buildtools) ["fortify"];
>  
> +  # https://github.com/dhall-lang/dhall-haskell/pull/1422

Could you expand this comment so that the nixpkgs maintainers will have a better idea when these overrides can be removed (without having to follow the link)?

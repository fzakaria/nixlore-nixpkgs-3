From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Thu, 20 Jul 2017 07:55:03 +0000
Message-ID: <27196.rc128447087@nixpkgs.nixlore.dev>
In-Reply-To: <27196.patch.a39cad9e8ef0@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev> <27196.patch.a39cad9e8ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#discussion_r128447087
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -24,15 +24,15 @@ self: super: {
>    cabal-install = super.cabal-install.overrideScope (self: super: { Cabal = self.Cabal_1_24_2_0; });
>  
>    # Link statically to avoid runtime dependency on GHC.
> -  jailbreak-cabal = (disableSharedExecutables super.jailbreak-cabal).override { Cabal = self.Cabal_1_20_0_4; };
> +  jailbreak-cabal = hasNoDataOutput ((disableSharedExecutables super.jailbreak-cabal).override { Cabal = self.Cabal_1_20_0_4; });

I believe that those `hasNoDataOutput` overrides can be safely removed now.

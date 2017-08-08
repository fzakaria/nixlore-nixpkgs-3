From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix `hoogleLocal` and `hoogle.nix` WIP
Date: Tue, 08 Aug 2017 00:35:04 +0000
Message-ID: <27991.rc131797320@nixpkgs.nixlore.dev>
In-Reply-To: <27991.rc131742719@nixpkgs.nixlore.dev>
References: <27991@nixpkgs.nixlore.dev> <27991.rc131742719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27991#discussion_r131797320
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -34,7 +34,7 @@ self: super: {
>    jailbreak-cabal = (disableSharedExecutables super.jailbreak-cabal).override { Cabal = self.Cabal_1_20_0_4; };
>  
>    # enable using a local hoogle with extra packagages in the database
> -  # nix-shell -p "haskellPackages.hoogleLocal (with haskellPackages; [ mtl lens ])"
> +  # nix-shell -p "haskellPackages.hoogleLocal { packages = with haskellPackages; [ mtl lens ]; }"

Though I can’t reconstruct right now why you have to use `overrideCabal` w/o default argument from the top of my head.

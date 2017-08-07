From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix `hoogleLocal` and `hoogle.nix` WIP
Date: Mon, 07 Aug 2017 19:27:11 +0000
Message-ID: <27991.rc131742719@nixpkgs.nixlore.dev>
In-Reply-To: <27991.patch.4e6c41e7fa8b@nixpkgs.nixlore.dev>
References: <27991@nixpkgs.nixlore.dev> <27991.patch.4e6c41e7fa8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27991#discussion_r131742719
X-GitHub-Login: peti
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

Why did you make that change? Since that function takes only one argument, I don't see why we should instruct people to call it with an explicit attribute name.

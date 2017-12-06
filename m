From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.tmp-postgres: Add pginit dependency
Date: Wed, 06 Dec 2017 04:35:07 +0000
Message-ID: <32324.rc155145037@nixpkgs.nixlore.dev>
In-Reply-To: <32324.rc154880345@nixpkgs.nixlore.dev>
References: <32324@nixpkgs.nixlore.dev> <32324.rc154880345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32324#discussion_r155145037
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -984,4 +984,9 @@ self: super: {
>      };
>    }).override { language-c = self.language-c_0_7_0; };
>  
> +  # Needs pginit to function and pgrep to verify.
> +  tmp-postgres = overrideCabal super.tmp-postgres (drv: {
> +    libraryToolDepends = [pkgs.postgresql];

Thanks, good idea, have fixed it.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.tmp-postgres: Add pginit dependency
Date: Tue, 05 Dec 2017 08:54:56 +0000
Message-ID: <32324.rc154880345@nixpkgs.nixlore.dev>
In-Reply-To: <32324.patch.e1c4beb8188b@nixpkgs.nixlore.dev>
References: <32324@nixpkgs.nixlore.dev> <32324.patch.e1c4beb8188b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32324#discussion_r154880345
X-GitHub-Login: peti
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

It's probably not safe to just replace the current value of these attribute with these new ones. Instead, these newbuild tools should be added to the existing lists, if there are any, to make sure that these overrides still work even if upstream changes the definitions in a new version. For example:

    testToolDepends = drv.testToolDepends or [] ++ [pkgs.procps];

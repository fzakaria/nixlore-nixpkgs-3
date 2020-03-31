From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.pandoc-crossref: fix build and more
Date: Tue, 31 Mar 2020 00:20:01 +0000
Message-ID: <83810.rc400570663@nixpkgs.nixlore.dev>
In-Reply-To: <83810.patch.835cac81b440@nixpkgs.nixlore.dev>
References: <83810@nixpkgs.nixlore.dev> <83810.patch.835cac81b440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83810#discussion_r400570663
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1193,10 +1192,9 @@ self: super: {
> [...]
> 
>    # Remove unecessary constraint:
> -  # https://github.com/agrafix/superbuffer/pull/2
> -  superbuffer = overrideCabal super.superbuffer (drv: {
> +  data-accessor-template = overrideCabal super.data-accessor-template (drv: {
>      postPatch = ''
> -      sed -i 's#QuickCheck < 2.10#QuickCheck < 2.13#' superbuffer.cabal
> +      sed -i 's#template-haskell >=2.11 && <2.15#template-haskell#' data-accessor-template.cabal

Could you add a comment on this line explaining why it is needed, and when we can expect to remove it?  And ideally report this upstream and link to the issue here?

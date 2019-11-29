From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] HaskellNet, HaskellNet-SSL: jailbreak to fix dependencies versions
Date: Fri, 29 Nov 2019 19:15:50 +0000
Message-ID: <73913.rc352229712@nixpkgs.nixlore.dev>
In-Reply-To: <73913.patch.3075f79b715e@nixpkgs.nixlore.dev>
References: <73913@nixpkgs.nixlore.dev> <73913.patch.3075f79b715e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73913#discussion_r352229712
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -142,26 +142,26 @@ self: super: {
>    vector = dontCheck (if pkgs.stdenv.isi686 then appendConfigureFlag super.vector "--ghc-options=-msse2" else super.vector);
>  
>    conduit-extra = if pkgs.stdenv.isDarwin
> -    then super.conduit-extra.overrideAttrs (drv: { __darwinAllowLocalNetworking = true; })
> -    else super.conduit-extra;
> +                  then super.conduit-extra.overrideAttrs (drv: { __darwinAllowLocalNetworking = true; })

Could you please explain a bit what this addition is about? Why is that attribute required?

From: "witkamp" <witkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] PostgREST: 0.3.2 -> HEAD
Date: Mon, 02 Jan 2017 00:36:15 +0000
Message-ID: <20884.rc94290817@nixpkgs.nixlore.dev>
In-Reply-To: <20884.rc94280628@nixpkgs.nixlore.dev>
References: <20884@nixpkgs.nixlore.dev> <20884.rc94280628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20884#discussion_r94290817
X-GitHub-Login: witkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -283,7 +283,22 @@ self: super: {
> [...]
> -  postgrest = dontCheck super.postgrest;
> +  
> +  postgrest = let 
> +      postgrest_pre = addBuildDepends super.postgrest [super.configurator super.heredoc super.insert-ordered-containers super.lens super.lens-aeson super.protolude self.swagger2];
> +      in
> +  dontHaddock (dontCheck (( overrideCabal postgrest_pre (drv: {
> +    enableSharedExecutables=false;
> +    version = "0.3.2-head";

Would it be better to add `--allow-newer` to the cabal flags instead?

`postgrest = dontCheck (appendConfigureFlag super.postgrest "--allow-newer");`

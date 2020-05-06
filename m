From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: tune generic-builder for more parallel build performance
Date: Wed, 06 May 2020 00:59:52 +0000
Message-ID: <86948.rc420492741@nixpkgs.nixlore.dev>
In-Reply-To: <86948@nixpkgs.nixlore.dev>
References: <86948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86948#discussion_r420492741
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -2,6 +2,7 @@
>  , withLLVM ? false
>  , postBuild ? ""
>  , ghcLibdir ? null # only used by ghcjs, when resolving plugins
> +, ghcOptions ? []

Could you add a comment for this line, ideally with an example of what can be passed here?  I think an example like `["-j16" "+RTS" "-A64M" "-RTS"]` makes it immediately obvious to Haskellers what these options are.

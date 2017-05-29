From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 29 May 2017 11:51:32 +0000
Message-ID: <25980.rc118921042@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.e149f0234451@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.e149f0234451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r118921042
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -44,111 +43,45 @@ let
> [...]
> -        };
> -    };
> -  };
> +  # The basicEnv should be put into passthru so that e.g. nix-shell can use it.
>  in
> -  bundlerEnv
> +  if pname == null then
> +    basicEnv // { inherit name basicEnv; }

I'm not sure if the `inherit name` will also change the derivation output name.

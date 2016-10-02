From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Sun, 02 Oct 2016 23:19:48 +0000
Message-ID: <19180.rc81480535@nixpkgs.nixlore.dev>
In-Reply-To: <19180.patch.2a194746a534@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev> <19180.patch.2a194746a534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#discussion_r81480535
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -6,7 +6,13 @@
> [...]
>  }@defs:
>  
> -{ name, gemset, gemfile, lockfile, ruby ? defs.ruby, gemConfig ? defaultGemConfig
> +{ gemset, gemfile, lockfile
> +# the name is infered from the pName and the associated gem version
> +, name ? null
> +# if the pName is set, only the associated gem will have it's bins exposed
> +, pName ? null

The [Haskell generic builder](https://github.com/NixOS/nixpkgs/blob/97fd9058235d9067b8760efec07643d06eada514/pkgs/development/haskell-modules/generic-builder.nix#L5) calls this `pname` with a lowercase "n"; it might be worthwhile to do the same here for the sake of consistency.

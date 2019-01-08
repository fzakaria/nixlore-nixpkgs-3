From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] (ruby-modules/gem): (refactor)
Date: Tue, 08 Jan 2019 14:03:58 +0000
Message-ID: <53525.rc246006340@nixpkgs.nixlore.dev>
In-Reply-To: <53525.patch.7ff096698dd3@nixpkgs.nixlore.dev>
References: <53525@nixpkgs.nixlore.dev> <53525.patch.7ff096698dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525#discussion_r246006340
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -142,6 +142,13 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
> [...]
>        echo "gem package built: $gempkg"
> +    elif [[ "$type" == "git" ]]; then
> +      ls .git | head -n 10
> +      git init
> +      git config user.email nixbld@localhost.none
> +      git config user.name Nix
> +      git add .
> +      git commit -m "Nixpkgs setup for rubygems" || true

I like this idea. Do you know if it's bit-reproducible?

You might be able to reduce a few lines by using `--author` and also add `--date=` just in case

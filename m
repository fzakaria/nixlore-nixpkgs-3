From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] (ruby-modules/gem): (refactor)
Date: Tue, 08 Jan 2019 14:49:33 +0000
Message-ID: <53525.rc246022568@nixpkgs.nixlore.dev>
In-Reply-To: <53525.rc246006340@nixpkgs.nixlore.dev>
References: <53525@nixpkgs.nixlore.dev> <53525.rc246006340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525#discussion_r246022568
X-GitHub-Login: alyssais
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

> I like this idea. Do you know if it's bit-reproducible?

It could definitely change between git versions. There’s a lot of stuff like initial repository config and sample hooks in a brand new repo.

Something like this could help:

https://github.com/NixOS/nixpkgs/blob/c51472854333a1236edf71d1972a0cc528c43704/pkgs/build-support/fetchgit/nix-prefetch-git#L245-L246

Aside from those, and possibly some other files like info/exclude, I think this would be bit-reproducible, unless the git repository format changed. There’s not really anything we could do about that, and it would already be a big problem for Nixpkgs.

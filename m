From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] (ruby-modules/gem): (refactor)
Date: Thu, 10 Jan 2019 22:53:41 +0000
Message-ID: <53525.rc246950897@nixpkgs.nixlore.dev>
In-Reply-To: <53525.rc246006340@nixpkgs.nixlore.dev>
References: <53525@nixpkgs.nixlore.dev> <53525.rc246006340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525#discussion_r246950897
X-GitHub-Login: nyarly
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

Excellent notes. I've removed the `commit` which removes the requirement for `config` and added that `rm`. Retesting on my problem repo still works.

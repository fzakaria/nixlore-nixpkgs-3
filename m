From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] (ruby-modules/gem): (refactor)
Date: Thu, 10 Jan 2019 23:46:43 +0000
Message-ID: <53525.rc246962569@nixpkgs.nixlore.dev>
In-Reply-To: <53525.patch.7ff096698dd3@nixpkgs.nixlore.dev>
References: <53525@nixpkgs.nixlore.dev> <53525.patch.7ff096698dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525#discussion_r246962569
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -142,6 +142,10 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
>        gempkg=$(echo "$output" | grep -oP 'File: \K(.*)')
>  
>        echo "gem package built: $gempkg"
> +    elif [[ "$type" == "git" ]]; then
> +      git init
> +      git add .
> +      rm -rf .git/logs/ .git/hooks/ .git/index .git/FETCH_HEAD .git/ORIG_HEAD .git/refs/remotes/origin/HEAD .git/config

Oh, really, you can remove `.git/index`? What's left in `.git` after this?

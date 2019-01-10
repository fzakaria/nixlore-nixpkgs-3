From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] (ruby-modules/gem): (refactor)
Date: Thu, 10 Jan 2019 22:09:01 +0000
Message-ID: <53525.rc246939149@nixpkgs.nixlore.dev>
In-Reply-To: <53525.rc246005475@nixpkgs.nixlore.dev>
References: <53525@nixpkgs.nixlore.dev> <53525.rc246005475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525#discussion_r246939149
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -142,6 +142,13 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
>        gempkg=$(echo "$output" | grep -oP 'File: \K(.*)')
>  
>        echo "gem package built: $gempkg"
> +    elif [[ "$type" == "git" ]]; then
> +      ls .git | head -n 10

It was for debugging. Removed.

From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pakcs: fixed for darwin
Date: Mon, 10 Oct 2016 21:30:55 +0000
Message-ID: <19437.rc82686833@nixpkgs.nixlore.dev>
In-Reply-To: <19437.patch.e9e69993b209@nixpkgs.nixlore.dev>
References: <19437@nixpkgs.nixlore.dev> <19437.patch.e9e69993b209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19437#discussion_r82686833
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -15,20 +15,30 @@ stdenv.mkDerivation {
> [...]
>    buildFlags = "world";
>  
> +  # still not fixed in upstream: abort trap 6 when called through
> +  # symlink on macos, so wrap binary
> +  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
> +    local prog="$out/bin/swipl"
> +    local hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
> +    mv $prog $hidden

Doesn't `makeWrapper` already take care of hiding the original for you?

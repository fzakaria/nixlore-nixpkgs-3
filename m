From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sat, 13 Oct 2018 21:57:12 +0000
Message-ID: <48337.rc224973175@nixpkgs.nixlore.dev>
In-Reply-To: <48337.patch.1f24685d93e9@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.patch.1f24685d93e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r224973175
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -17,6 +17,12 @@ stdenv.mkDerivation {
>      inherit sha256;
>    };
>  
> +  patches = [
> +    (fetchpatch {

This could actually be `fetchurl`, but I'm not sure if I should use it here or leave `fetchpatch` for consistency.

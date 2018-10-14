From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sun, 14 Oct 2018 14:09:04 +0000
Message-ID: <48337.rc224994087@nixpkgs.nixlore.dev>
In-Reply-To: <48337.rc224973175@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.rc224973175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r224994087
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

Maybe. @grahamc, what do you think?

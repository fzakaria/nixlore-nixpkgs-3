From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sun, 14 Oct 2018 14:03:45 +0000
Message-ID: <48337.rc224993915@nixpkgs.nixlore.dev>
In-Reply-To: <48337.rc224973175@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.rc224973175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r224993915
X-GitHub-Login: xeji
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

I think it would be better to add this patch to nixpkgs repo. The general preference (as I understand it) is to use `fetchpatch` for patches from upstream, other distros or other authors, while patches written specifically for nixpkgs should be added to our repo.

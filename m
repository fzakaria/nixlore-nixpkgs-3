From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Sun, 27 Aug 2017 22:58:12 +0000
Message-ID: <28621.rc135423499@nixpkgs.nixlore.dev>
In-Reply-To: <28621@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#discussion_r135423499
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
> @@ -1,26 +1,35 @@
> [...]
> +, makeWrapper, fuse
> +}:
>  
>  buildGoPackage rec {
>    name = "ipfs-${version}";
> -  version = "0.4.10";
> -  rev = "4679f806bd00c0a5299c22c82d1fbfdbad928e6d";
> +  version = "0.4.11-pre";

What's the reason to package an unreleased version? We generally try to use releases with patches to fix specific issues if needed.

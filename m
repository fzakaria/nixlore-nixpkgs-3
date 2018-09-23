From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 21:43:44 +0000
Message-ID: <47209.rc219712622@nixpkgs.nixlore.dev>
In-Reply-To: <47209.rc219696547@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev> <47209.rc219696547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#discussion_r219712622
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -6,6 +6,15 @@
>  , szip ? null
>  }:
>  
> +let
> +  debianPatches = fetchurl {
> +    # NOTE: debian hasn't packaged 4.2.14 just yet, but these patches apply cleanly.
> +    url = "mirror://debian/pool/main/libh/libhdf4/libhdf4_4.2.13-4.debian.tar.xz";

(and  yes , `fetchpatch` ing each patch individually is the standard way to do it :+1: ).

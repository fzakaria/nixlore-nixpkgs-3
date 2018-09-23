From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 21:40:20 +0000
Message-ID: <47209.rc219712522@nixpkgs.nixlore.dev>
In-Reply-To: <47209.rc219696547@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev> <47209.rc219696547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#discussion_r219712522
X-GitHub-Login: andrew-d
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

Oh, good to know!  I switched to individual `fetchpatch`es for those patches, since I didn't want to clone the whole git repo in order to fetch 4 files :smiley:

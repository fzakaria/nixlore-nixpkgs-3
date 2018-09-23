From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 11:53:43 +0000
Message-ID: <47209.rc219696547@nixpkgs.nixlore.dev>
In-Reply-To: <47209.patch.e8f0411d0f35@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev> <47209.patch.e8f0411d0f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#discussion_r219696547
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

These debian source URLs are not stable. They're not under version control and may be removed when Debian releases a new patch level (for instance, 4.2.13-3 doesn't exist anymore, only 4.2.13-4), leading to 404s in our builds ... 

Please `fetchpatch` the patches from the Debian gitlab repo https://salsa.debian.org/debian-gis-team/hdf4/tree/4e4e3f543e325911533b8617e2eb4082987f9fe2/debian/patches instead. These are pinned to a git revision and don't change or disappear.

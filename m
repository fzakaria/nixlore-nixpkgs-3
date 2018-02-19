From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Mon, 19 Feb 2018 08:13:20 +0000
Message-ID: <35142.rc169006469@nixpkgs.nixlore.dev>
In-Reply-To: <35142.patch.2a532e2496f5@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev> <35142.patch.2a532e2496f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#discussion_r169006469
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
>    buildInputs = [ cpio zlib bzip2 file libarchive nspr nss db xz python lua ];
>  
>    # rpm/rpmlib.h includes popt.h, and then the pkg-config file mentions these as linkage requirements
> -  propagatedBuildInputs = [ popt elfutils nss db bzip2 libarchive libbfd ];
> +  propagatedBuildInputs = [ popt nss db bzip2 libarchive libbfd ]
> +    ++ stdenv.lib.optionals stdenv.isLinux elfutils;

The checker marks line 21.  `optionals` takes a _list_ as the second parameter, so either use a singleton list or `optional` instead.

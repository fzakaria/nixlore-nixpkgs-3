From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: fix CVE-2018-18662
Date: Sun, 30 Dec 2018 18:44:44 +0000
Message-ID: <53009.rc244542512@nixpkgs.nixlore.dev>
In-Reply-To: <53009.rc244523679@nixpkgs.nixlore.dev>
References: <53009@nixpkgs.nixlore.dev> <53009.rc244523679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53009#discussion_r244542512
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -24,7 +24,14 @@ in stdenv.mkDerivation rec {
> [...]
>      # Use shared libraries to decrease size
> -       stdenv.lib.optional (!stdenv.isDarwin) ./mupdf-1.14-shared_libs.patch
> +    (stdenv.lib.optional (!stdenv.isDarwin) ./mupdf-1.14-shared_libs.patch)
> +    ++
> +    [( fetchpatch {
> +        name = "CVE-2018-18662";
> +        url = "http://git.ghostscript.com/?p=mupdf.git;a=patch;h=164ddc22ee0d5b63a81d5148f44c37dd132a9356";
> +        sha256 = "0cclplchsjbpqcsb4dvh0gz7g3iks0sd9x6bj4mdn3sakmgxclgv";

oh that is true, i changed fetchpatch to fetchurl because fetchpatch was not working before. when setting the name it works again. i fix this.

Actually i just took the correct hash from the ofborg logs :)

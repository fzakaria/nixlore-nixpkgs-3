From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: fix CVE-2018-18662
Date: Sun, 30 Dec 2018 04:01:35 +0000
Message-ID: <53009.rc244523679@nixpkgs.nixlore.dev>
In-Reply-To: <53009.patch.388f5e08a40a@nixpkgs.nixlore.dev>
References: <53009@nixpkgs.nixlore.dev> <53009.patch.388f5e08a40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53009#discussion_r244523679
X-GitHub-Login: worldofpeace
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

If you look at the [build](https://logs.nix.ci/?key=nixos/nixpkgs.53009&attempt_id=ad7500fe-cbf6-4460-b2d4-110ab8fd17bf) it failed with invalid hash. 
That's because `fetchpatch` normalizes the patch and results in a different hash than what `nix-prefetch-url` will output.

So you have to do the roundrobin thingy with
```
0000000000000000000000000000000000000000000000000000
```
as the sha256.

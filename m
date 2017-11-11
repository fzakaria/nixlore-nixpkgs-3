From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Fix multiple cves
Date: Sat, 11 Nov 2017 08:49:06 +0000
Message-ID: <31437.rc150379072@nixpkgs.nixlore.dev>
In-Reply-To: <31437.patch.4b759a0011dd@nixpkgs.nixlore.dev>
References: <31437@nixpkgs.nixlore.dev> <31437.patch.4b759a0011dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31437#discussion_r150379072
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/rzip/default.nix b/pkgs/tools/compression/rzip/default.nix
> @@ -8,6 +8,14 @@ stdenv.mkDerivation {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      name = "CVE-2017-8364-fill-buffer.patch";
> +      url = https://sources.debian.net/data/main/r/rzip/2.1-4.1/debian/patches/80-CVE-2017-8364-fill-buffer.patch;
> +      sha256 = "0jcjlx9ksdvxvjyxmyzscx9ar9992iy5icw0sc3n0p09qi4d6x1r";
> +    })
> +  ];
> +

For non-generated patches it seems better to use `fetchurl`, but let's keep this as it is.

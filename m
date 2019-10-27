From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtiff: 4.0.10 -> 4.1.0
Date: Sun, 27 Oct 2019 14:35:55 +0000
Message-ID: <72092.rc339346026@nixpkgs.nixlore.dev>
In-Reply-To: <72092.patch.2223e618b84e@nixpkgs.nixlore.dev>
References: <72092@nixpkgs.nixlore.dev> <72092.patch.2223e618b84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72092#discussion_r339346026
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
>        name = "CVE-2019-6128.patch";
>        sha256 = "03yvsfq6dxjd3v8ypfwz6cpz2iymqwcbawqqlmkh40dayi7fgizr";
>      })
> +    (fetchurl {
> +      url = "https://gitlab.com/libtiff/libtiff/commit/802d3cbf3043be5dce5317e140ccb1c17a6a2d39.patch";
> +      name = "CVE-2019-7663";

```suggestion
      name = "CVE-2019-7663.patch";
```

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] corrected postgresql support for gdal 3.0+
Date: Fri, 14 Feb 2020 21:26:22 +0000
Message-ID: <80127.rc379651602@nixpkgs.nixlore.dev>
In-Reply-To: <80127.patch.78b6642e5d5c@nixpkgs.nixlore.dev>
References: <80127@nixpkgs.nixlore.dev> <80127.patch.78b6642e5d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80127#discussion_r379651602
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -55,9 +55,9 @@ stdenv.mkDerivation rec {
>    # - Unset CC and CXX as they confuse libtool.
>    # - teach gdal that libdf is the legacy name for libhdf
>    preConfigure = ''
> -      substituteInPlace configure \
> -      --replace "-lmfhdf -ldf" "-lmfhdf -lhdf"
> -    '';
> +    substituteInPlace configure \
> +    --replace "-lmfhdf -ldf" "-lmfhdf -lhdf"

The new indentations (2 spaces) are better but line continuations should be indented as well.

```suggestion
      --replace "-lmfhdf -ldf" "-lmfhdf -lhdf"
```

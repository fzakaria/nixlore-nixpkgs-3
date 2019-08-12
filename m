From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: Properly clean up static/shared distinction
Date: Mon, 12 Aug 2019 05:07:17 +0000
Message-ID: <66490.rc312780573@nixpkgs.nixlore.dev>
In-Reply-To: <66490.patch.3d87db94a249@nixpkgs.nixlore.dev>
References: <66490@nixpkgs.nixlore.dev> <66490.patch.3d87db94a249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66490#discussion_r312780573
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -54,6 +71,8 @@ stdenv.mkDerivation (rec {
>    # to the bootstrap-tools libgcc (as uses to happen on arm/mips)
>    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString (!stdenv.hostPlatform.isDarwin) "-static-libgcc";
>  
> +  # We don't strip on static cross-compilatoin because of reports that native

```suggestion
  # We don't strip on static cross-compilation because of reports that native
```

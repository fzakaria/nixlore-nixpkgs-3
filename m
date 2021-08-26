From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Thu, 26 Aug 2021 09:31:26 +0000
Message-ID: <66415.rc696459765@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.10005589c301@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.10005589c301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r696459765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blitz/default.nix b/pkgs/development/libraries/blitz/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    ++ optional enablePadding "--enable-array-length-padding"
> +    ++ optional enableSerialization "--enable-serialization"
> +    ++ optionals (boost != null) [
> +      "--with-boost=${boost.dev}"
> +      "--with-boost-libdir=${boost.out}/lib"
> +    ]
> +    ++ optional stdenv.is64bit "--enable-64bit"
> +    ;

```suggestion
  configureFlags = [
    "--enable-shared"
    "--disable-static"
    "--enable-fortran"
    "--enable-optimize"
    "--with-pic=yes"
    "--enable-html-docs"
    "--disable-doxygen"
    "--disable-dot"
    "--disable-latex-docs"
    "--enable-simd-width=${toString simdWidth}"
  ] ++ optional enablePadding "--enable-array-length-padding"
  ++ optional enableSerialization "--enable-serialization"
  ++ optionals (boost != null) [
    "--with-boost=${boost.dev}"
    "--with-boost-libdir=${boost.out}/lib"
  ] ++ optional stdenv.is64bit "--enable-64bit";
```

From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdk-pixbuf: fix loader.cache on darwin
Date: Wed, 06 Jun 2018 10:35:37 +0000
Message-ID: <41559.rc193366082@nixpkgs.nixlore.dev>
In-Reply-To: <41559.rc193362311@nixpkgs.nixlore.dev>
References: <41559@nixpkgs.nixlore.dev> <41559.rc193362311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41559#discussion_r193366082
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -73,21 +73,25 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postInstall =
> -    # All except one utility seem to be only useful during building.
> +    # meson erroneously installs loaders with .dylib extension on Darwin.
> +    # Their @rpath has to be replaced before gdk-pixbuf-query-loaders looks at them.
> +    stdenv.lib.optionalString stdenv.isDarwin ''
> +      for f in $out/${passthru.moduleDir}/*.dylib; do
> +          install_name_tool -change @rpath/libgdk_pixbuf-2.0.0.dylib $out/lib/libgdk_pixbuf-2.0.0.dylib $f

I'm not sure that you got this right. The old libs looked like this:
```
/nix/store/bkw80djwwgi868v02nd9xhizbxbj6f22-gdk-pixbuf-2.36.7/lib
├── gdk-pixbuf-2.0
│   └── 2.10.0
│       ├── loaders
…
│       │   ├── libpixbufloader-png.la
│       │   ├── libpixbufloader-png.so
…
│       └── loaders.cache
├── libgdk_pixbuf-2.0.0.dylib
├── libgdk_pixbuf-2.0.dylib -> libgdk_pixbuf-2.0.0.dylib
…
```
and the new libs look like this:
```
/nix/store/xr59fg3v6js0kkpbvsdvfn8382fsqqz0-gdk-pixbuf-2.36.12/lib
├── gdk-pixbuf-2.0
│   └── 2.10.0
│       ├── loaders
…
│       │   ├── libpixbufloader-png.dylib (after this PR becomes .so)
…
│       └── loaders.cache
├── libgdk_pixbuf-2.0.0.dylib
├── libgdk_pixbuf-2.0.dylib -> libgdk_pixbuf-2.0.0.dylib
…

```
`install_name_tool` updates `libpixbufloader-png.dylib` et al. to load `$out/lib/libgdk_pixbuf-2.0.dylib`.

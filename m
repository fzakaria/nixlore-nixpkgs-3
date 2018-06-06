From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdk-pixbuf: fix loader.cache on darwin
Date: Wed, 06 Jun 2018 10:19:23 +0000
Message-ID: <41559.rc193363061@nixpkgs.nixlore.dev>
In-Reply-To: <41559.rc193362311@nixpkgs.nixlore.dev>
References: <41559@nixpkgs.nixlore.dev> <41559.rc193362311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41559#discussion_r193363061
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

No, it is a normal lib, not a GLib module, and it was `.dylib` in gdk-pixbuf-2.36.7.

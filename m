From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: Fix buildInputs vs nativeBuildInputs
Date: Tue, 26 May 2020 22:56:58 +0000
Message-ID: <88979.rc430751991@nixpkgs.nixlore.dev>
In-Reply-To: <88979.rc430745696@nixpkgs.nixlore.dev>
References: <88979@nixpkgs.nixlore.dev> <88979.rc430745696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88979#discussion_r430751991
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
> @@ -17,9 +17,12 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  buildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
> +  buildInputs = [
> +    gobject-introspection
> +    glib

These not being available for target triple were causing the configure stage to fail, as such:

```
atk> WARNING: Could not detect glib version, assuming 2.54. You may get build errors if your glib is older.
atk> atk/meson.build:138:2: ERROR: dependency gobject-introspection-1.0 not found:
atk> Package gobject-introspection-1.0 was not found in the pkg-config search path.
atk> Perhaps you should add the directory containing `gobject-introspection-1.0.pc'
atk> to the PKG_CONFIG_PATH environment variable
atk> No package 'gobject-introspection-1.0' found
```

Meson logs reveal that it is looking at targets’ pkg-config for gobject-introspection.

It _might_ be the case that these two dependencies for both target and host are necessary, that the package being built has a buggy build definition etc, but I am unable to really verify that complete _cross-_compilation works with this change because there are a number of dependencies that fail to build before it.

That said, `glib` is already present in `propagatedBuildInputs` so moving `glib` from native to plain `buildInputs` is indeed superfluous.

I guess its better to close this for now and revisit once gobject-introspection crossbuild works at all.

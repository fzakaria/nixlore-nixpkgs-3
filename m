From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glib: add bin output for gvfs executables
Date: Thu, 05 Apr 2018 23:56:10 +0000
Message-ID: <38486.rc179631313@nixpkgs.nixlore.dev>
In-Reply-To: <38486.patch.4b7c52e010b0@nixpkgs.nixlore.dev>
References: <38486@nixpkgs.nixlore.dev> <38486.patch.4b7c52e010b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38486#discussion_r179631313
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
> @@ -63,15 +63,15 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace generated/gtkd/gtkc/glib.d \
> -      --replace libglib-2.0.so.0 ${glib}/lib/libglib-2.0.so.0 \
> -      --replace libgmodule-2.0.so.0 ${glib}/lib/libgmodule-2.0.so.0 \
> -      --replace libgobject-2.0.so.0 ${glib}/lib/libgobject-2.0.so.0 \
> -      --replace libglib-2.0.0.dylib ${glib}/lib/libglib-2.0.0.dylib \
> -      --replace libgmodule-2.0.0.dylib ${glib}/lib/libgmodule-2.0.0.dylib \
> -      --replace libgobject-2.0.0.dylib ${glib}/lib/libgobject-2.0.0.dylib
> +      --replace libglib-2.0.so.0 ${glib.out}/lib/libglib-2.0.so.0 \

Maybe use `stdenv.lib.getLib` for greater accuracy?

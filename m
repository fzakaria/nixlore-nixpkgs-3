From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Mon, 10 Sep 2018 20:30:06 +0000
Message-ID: <45328.rc216461741@nixpkgs.nixlore.dev>
In-Reply-To: <45328.patch.88cd633ea4de@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev> <45328.patch.88cd633ea4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#discussion_r216461741
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13467,21 +13467,16 @@ with pkgs;
> [...]
> -      libxslt expat libpng zlib perl mesa_drivers spice-protocol libunwind
> -      dbus libuuid openssl gperf m4 libevdev tradcpp libinput mcpp makeWrapper autoreconfHook
> -      autoconf automake libtool mtdev pixman libGL libGLU
> -      cairo epoxy;
> -    inherit (buildPackages) pkgconfig xmlto asciidoc flex bison;
> -    inherit (darwin) apple_sdk cf-private libobjc;
> +  xorg = recurseIntoAttrs ((lib.callPackagesWith pkgs ../servers/x11/xorg {
> +  }).overrideScope (lib.callPackageWith pkgs ../servers/x11/xorg/overrides.nix {

Can we do inline https://github.com/NixOS/nixpkgs/blob/f305b9b0862f28a85a3dcc2a517d4fcb345abc42/lib/customisation.nix#L201 to get something like
```
(lib.fixedPoints.extends (import ../servers/x11/xorg/overrides.nix) (import ../servers/x11/xorg)
```
(This ignores the flip. That would be for the odd order of `self: super:`, when you already did idiomatic `self: super:`.)

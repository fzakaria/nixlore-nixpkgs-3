From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: Fix webkitgtk for macOS
Date: Mon, 23 Apr 2018 16:59:55 +0000
Message-ID: <33307.rc183467535@nixpkgs.nixlore.dev>
In-Reply-To: <33307.patch.35b706f4937d@nixpkgs.nixlore.dev>
References: <33307@nixpkgs.nixlore.dev> <33307.patch.35b706f4937d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33307#discussion_r183467535
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
> @@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig intltool ];
>    propagatedBuildInputs = [ glib gnutls libproxy gsettings_desktop_schemas ];
>  
> +  NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-lintl";

This should no longer be required.

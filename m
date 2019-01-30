From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: link libXcursor when using lucid toolkit
Date: Wed, 30 Jan 2019 08:14:21 +0000
Message-ID: <54916.rc252151359@nixpkgs.nixlore.dev>
In-Reply-To: <54916.patch.5af6e9f75e89@nixpkgs.nixlore.dev>
References: <54916@nixpkgs.nixlore.dev> <54916.patch.5af6e9f75e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54916#discussion_r252151359
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -2,6 +2,7 @@
>  , pkgconfig, gettext, libXft, dbus, libpng, libjpeg, libungif
>  , libtiff, librsvg, gconf, libxml2, imagemagick, gnutls, libselinux
>  , alsaLib, cairo, acl, gpm, cf-private, AppKit, GSS, ImageIO, m17n_lib, libotf
> +, xorg

Please don't add the entire `xorg` package set as a function parameter. Please take only those packages as an argument that you actually use, i.e. `libXcursor`.

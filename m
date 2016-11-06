From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volnoti: init at git-2019-09-26
Date: Sun, 06 Nov 2016 09:32:00 +0000
Message-ID: <20175.rc86682290@nixpkgs.nixlore.dev>
In-Reply-To: <20175.patch.ec6477d87aca@nixpkgs.nixlore.dev>
References: <20175@nixpkgs.nixlore.dev> <20175.patch.ec6477d87aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20175#discussion_r86682290
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/volnoti/default.nix b/pkgs/applications/misc/volnoti/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub
> +, pkgconfig, dbus, gdk_pixbuf, glib, libX11, gtk2
> +, dbus_glib, autoreconfHook }:
> +
> +stdenv.mkDerivation rec {
> +  name = "volnoti-${version}";
> +  version = "git-2019-09-26";

Please change name to `volnoti-unstable-${version}` and version to `2013-09-23`. See about [package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming) in the Nixpkgs manual.

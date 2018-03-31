From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_quodlibet:_3.9.1_=E2=86=92_4.0.2?=
Date: Sat, 31 Mar 2018 11:06:24 +0000
Message-ID: <38122.rc178429623@nixpkgs.nixlore.dev>
In-Reply-To: <38122.patch.d2ce3a9bda57@nixpkgs.nixlore.dev>
References: <38122@nixpkgs.nixlore.dev> <38122.patch.d2ce3a9bda57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38122#discussion_r178429623
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -1,44 +1,62 @@
> -{ stdenv, fetchurl, python2Packages, wrapGAppsHook, gettext, intltool, libsoup, gnome3,
> -  tag ? "",
> +{ stdenv, fetchurl, buildPythonApplication, wrapGAppsHook, gettext, intltool, libsoup, gnome3, gtk3, gdk_pixbuf,

Do not pass in the individual items of the Python package set but instead the package set or `python`.

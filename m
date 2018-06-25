From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygtkglext: init at 1.1.0
Date: Mon, 25 Jun 2018 09:02:49 +0000
Message-ID: <42555.rc197724914@nixpkgs.nixlore.dev>
In-Reply-To: <42555.patch.f058c710a0ea@nixpkgs.nixlore.dev>
References: <42555@nixpkgs.nixlore.dev> <42555.patch.f058c710a0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42555#discussion_r197724914
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygtkglext/default.nix b/pkgs/development/python-modules/pygtkglext/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchurl, buildPythonPackage, pkgconfig, gtk2, pygtk, gtkglext, pygobject2
> +, libglade ? null, libGLU, xorg, isPy3k }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pygtkglext";
> +  version = "1.1.0";
> +  name = pname + "-" + version;

The `name` attribute is added by `buildPython*` and should therefore be removed.

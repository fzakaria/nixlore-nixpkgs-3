From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagescan: init at 3.59.2
Date: Sat, 28 Sep 2019 20:30:02 +0000
Message-ID: <69894.rc329325884@nixpkgs.nixlore.dev>
In-Reply-To: <69894.patch.de9bbc889964@nixpkgs.nixlore.dev>
References: <69894@nixpkgs.nixlore.dev> <69894.patch.de9bbc889964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69894#discussion_r329325884
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/imagescan/default.nix b/pkgs/misc/drivers/imagescan/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchgit, pkgconfig, patchelf, boost, udev, libusb, imagemagick
> +, sane-backends, gtkmm2 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "imagescan-${version}";
> +  version = "3.59.2";
> +  src = fetchgit {

Please use ``fetchFromGitHub```.

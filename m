From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: init at 2.11.0
Date: Wed, 09 May 2018 16:58:54 +0000
Message-ID: <40225.rc187106891@nixpkgs.nixlore.dev>
In-Reply-To: <40225.patch.8a9402c20718@nixpkgs.nixlore.dev>
References: <40225@nixpkgs.nixlore.dev> <40225.patch.8a9402c20718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40225#discussion_r187106891
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchurl, cmake, pkgconfig, libusb }:
> +
> +stdenv.mkDerivation rec {
> +  name = "librealsense-${version}";
> +  version = "2.11.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/IntelRealSense/librealsense/archive/v${version}.tar.gz";

You should be able to use `fetchFromGithub`.

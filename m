From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-orienteering-mapper: init at 0.8.1
Date: Tue, 18 Jun 2019 20:12:05 +0000
Message-ID: <37326.rc295006446@nixpkgs.nixlore.dev>
In-Reply-To: <37326.patch.5632cb9f6232@nixpkgs.nixlore.dev>
References: <37326@nixpkgs.nixlore.dev> <37326.patch.5632cb9f6232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37326#discussion_r295006446
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/openorienteering-mapper/default.nix b/pkgs/applications/gis/openorienteering-mapper/default.nix
> @@ -0,0 +1,66 @@
> +{ stdenv, fetchFromGitHub, gdal, cmake, ninja, proj, clipper, zlib, qtbase, qttools
> +  , qtlocation, qtsensors, doxygen, cups, makeWrapper
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "OpenOrienteering-Mapper-${version}";

@mpickering

[13.2. Package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming):

> The name attribute must not contain uppercase letters — e.g., "mplayer-1.0rc2" instead of "MPlayer-1.0rc2".

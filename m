From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysdl2: init at 0.9.6
Date: Tue, 27 Mar 2018 10:59:15 +0000
Message-ID: <36506.rc177384682@nixpkgs.nixlore.dev>
In-Reply-To: <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
References: <36506@nixpkgs.nixlore.dev> <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36506#discussion_r177384682
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, buildPythonPackage, fetchurl, SDL2, SDL2_ttf, SDL2_image, SDL2_gfx, SDL2_mixer, pyopengl }:
> +
> +buildPythonPackage rec {
> +  pname = "PySDL2";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.

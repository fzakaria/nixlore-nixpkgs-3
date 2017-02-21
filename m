From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymol: init at 1.8.4
Date: Tue, 21 Feb 2017 04:47:38 +0000
Message-ID: <23007.rc102131831@nixpkgs.nixlore.dev>
In-Reply-To: <23007.patch.12b3b8ba6123@nixpkgs.nixlore.dev>
References: <23007@nixpkgs.nixlore.dev> <23007.patch.12b3b8ba6123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23007#discussion_r102131831
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, python27Packages, glew, freeglut, libpng, libxml2, tk, freetype }:
> +
> +let
> +  version = "1.8.4.0";
> +in
> +stdenv.mkDerivation {

There is also `buildPythonApplication` in `pythonPackages` which should automate all the phases you have overriden. Have you tried that?

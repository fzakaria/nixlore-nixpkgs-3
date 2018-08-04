From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sat, 04 Aug 2018 09:39:53 +0000
Message-ID: <44446.rc207704451@nixpkgs.nixlore.dev>
In-Reply-To: <44446.r143378328@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.r143378328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207704451
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-python3/default.nix b/pkgs/development/python-modules/robotframework-python3/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchPypi, buildPythonPackage, six }:
> +
> +with stdenv.lib;
> +
> +buildPythonPackage rec {
> +  name  = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.

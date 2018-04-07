From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ewmh: init at 0.1.6
Date: Sat, 07 Apr 2018 05:31:42 +0000
Message-ID: <38532.rc179909065@nixpkgs.nixlore.dev>
In-Reply-To: <38532.patch.1d0bff83d9f8@nixpkgs.nixlore.dev>
References: <38532@nixpkgs.nixlore.dev> <38532.patch.1d0bff83d9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38532#discussion_r179909065
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ewmh/default.nix b/pkgs/development/python-modules/ewmh/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi, python-xlib }:
> +
> +buildPythonPackage rec {
> +  pname = "ewmh";
> +  version = "0.1.6";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.jsbeautifier: init at 1.6.4.0
Date: Sun, 25 Sep 2016 19:40:02 +0000
Message-ID: <18958.rc80390090@nixpkgs.nixlore.dev>
In-Reply-To: <18958.patch.30e3cfade42c@nixpkgs.nixlore.dev>
References: <18958@nixpkgs.nixlore.dev> <18958.patch.30e3cfade42c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18958#discussion_r80390090
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, python, wrapPython, pytest }:
> +
> +stdenv.mkDerivation rec {

this is a python package. Please use `buildPythonPackage` and put the whole expression in `python-packages.nix`. Check the expressions in that file to see how it should be used.

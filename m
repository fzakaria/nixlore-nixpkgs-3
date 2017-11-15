From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Wed, 15 Nov 2017 20:13:34 +0000
Message-ID: <31574.rc151239448@nixpkgs.nixlore.dev>
In-Reply-To: <31574.patch.c122dadb51f7@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev> <31574.patch.c122dadb51f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#discussion_r151239448
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, lib, buildPythonPackage, fetchurl, pythonPackages }:
> +
> +buildPythonPackage rec {
> +  name = "ConfigArgParse-${version}";

`pname = "ConfigArgParse";`
and drop the name attribute.
This is something new in `buildPythonPackage`.

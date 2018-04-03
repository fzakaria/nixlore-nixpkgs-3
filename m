From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.black: init at 18.4a0
Date: Tue, 03 Apr 2018 13:29:40 +0000
Message-ID: <38386.rc178823516@nixpkgs.nixlore.dev>
In-Reply-To: <38386.patch.e5189a2894f0@nixpkgs.nixlore.dev>
References: <38386@nixpkgs.nixlore.dev> <38386.patch.e5189a2894f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38386#discussion_r178823516
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, attrs, click }:
> +
> +buildPythonPackage rec {
> +  pname = "black";
> +  version = "18.4a0";
> +  name = "${pname}-${version}";

When using `buildPythonPackage` the `name` attribute defaults to `name = "${pname}-${version}";` so this line can be omitted.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifconfig-parser and jc: init
Date: Sun, 16 Feb 2020 00:59:29 +0000
Message-ID: <79452.rc379866820@nixpkgs.nixlore.dev>
In-Reply-To: <79452.rc379640170@nixpkgs.nixlore.dev>
References: <79452@nixpkgs.nixlore.dev> <79452.rc379640170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79452#discussion_r379866820
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchPypi,
> +  ruamel_yaml, ifconfig-parser, xmltodict }:
> +
> +buildPythonPackage rec {
> +  pname = "jc";
> +  version = "1.7.2";

adding it to `python-modules` will mean that the python2 package will try to build this, please apply my suggestions

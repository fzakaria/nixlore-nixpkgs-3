From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Wed, 14 Feb 2018 22:12:45 +0000
Message-ID: <34980.rc168326801@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r168326801
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
> @@ -1,20 +1,20 @@
>  { stdenv, fetchurl, openssl, makeWrapper, buildPythonApplication
> -, pytest, dnspython }:
> +, pytest, dnspython, pynacl, authres, python }:
>  
>  buildPythonApplication rec {
>    name = "${pname}-${version}";

Please get rid of `name`. It is not needed any more.

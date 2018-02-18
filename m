From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Sun, 18 Feb 2018 15:56:47 +0000
Message-ID: <34980.rc168956194@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r168956194
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchurl, openssl, makeWrapper, buildPythonApplication
> +, pytest, dnspython, pynacl, authres }:
> +
> +buildPythonApplication rec {
> +  pname = "authres";
> +  majorversion = "1.0";
> +  minorversion = "1";

these two are not parameters of `buildPythonApplication` and thus best moved into a `let ... in` expression.

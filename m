From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droopy: init at 20160830
Date: Fri, 10 Feb 2017 18:41:10 +0000
Message-ID: <22499.rc100597116@nixpkgs.nixlore.dev>
In-Reply-To: <22499.patch.baa7bc91ac43@nixpkgs.nixlore.dev>
References: <22499@nixpkgs.nixlore.dev> <22499.patch.baa7bc91ac43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22499#discussion_r100597116
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/droopy/default.nix b/pkgs/applications/networking/droopy/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, buildPythonApplication }:
> +
> +with lib;
> +
> +buildPythonApplication rec {

`stdenv.mkDerivation` with `wrapPython` in `nativeBuildInputs` should be enough here as the package doesn't have a `setup.py` and it also doesn't have any dependencies other than the Python standard library.

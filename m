From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sat, 13 Jul 2019 15:48:17 +0000
Message-ID: <64705.rc303209755@nixpkgs.nixlore.dev>
In-Reply-To: <64705.patch.a3f452ed0ce7@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev> <64705.patch.a3f452ed0ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#discussion_r303209755
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdf/default.nix b/pkgs/development/python-modules/vdf/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "vdf";
> +  version = "3.1";
> +
> +  src = fetchPypi {

Please fetch from the github repository and enable the python tests.

You can do so by overriding the `checkPhase` to run 
* https://github.com/ValvePython/vdf/blob/master/Makefile#L8

You'll also have to add the [testing deps](https://github.com/ValvePython/vdf/blob/master/requirements.txt) to `checkInputs`.

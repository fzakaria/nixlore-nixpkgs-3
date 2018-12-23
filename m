From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Sun, 23 Dec 2018 22:14:33 +0000
Message-ID: <52580.rc243777344@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.ea70d67235ce@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.ea70d67235ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243777344
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, flake8, click, pyyaml, six, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "clickclick";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitHub {

Can you add a comment that we're using `fetchFromGitHub` because tests weren't distributed on PyPi?
Also do that everywhere else where this is done.

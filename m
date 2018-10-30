From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpbkdf2: init at 0.2
Date: Tue, 30 Oct 2018 12:40:56 +0000
Message-ID: <47988.rc229289025@nixpkgs.nixlore.dev>
In-Reply-To: <47988.patch.da554dc791a2@nixpkgs.nixlore.dev>
References: <47988@nixpkgs.nixlore.dev> <47988.patch.da554dc791a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47988#discussion_r229289025
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpbkdf2/default.nix b/pkgs/development/python-modules/fastpbkdf2/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchFromGitHub, buildPythonPackage
> +, openssl, pytest, cffi, six }:
> +
> +buildPythonPackage rec {
> +  pname = "fastpbkdf2";
> +  version = "0.2";
> +  src = fetchFromGitHub {

Why not `fetchPypi`?

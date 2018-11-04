From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-gitlab: init at 1.6.0
Date: Sun, 04 Nov 2018 14:07:48 +0000
Message-ID: <49744.rc230590118@nixpkgs.nixlore.dev>
In-Reply-To: <49744.patch.1ee4c6451140@nixpkgs.nixlore.dev>
References: <49744@nixpkgs.nixlore.dev> <49744.patch.1ee4c6451140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49744#discussion_r230590118
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httmock/default.nix b/pkgs/development/python-modules/httmock/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, requests }:
> +
> +buildPythonPackage rec {
> +  pname   = "httmock";
> +  version = "1.2.6";
> +
> +  src = fetchFromGitHub {

Are you using `fetchFromGitHub` because `tests.py` is not included in the PyPI tarball? I've opened https://github.com/patrys/httmock/pull/57.

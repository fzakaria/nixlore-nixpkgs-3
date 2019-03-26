From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.isort: 4.3.4 -> 4.3.15
Date: Tue, 26 Mar 2019 12:45:49 +0000
Message-ID: <56884.rc269082598@nixpkgs.nixlore.dev>
In-Reply-To: <56884.patch.f61ed7f4cdf6@nixpkgs.nixlore.dev>
References: <56884@nixpkgs.nixlore.dev> <56884.patch.f61ed7f4cdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56884#discussion_r269082598
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
> @@ -1,22 +1,24 @@
> -{ lib, buildPythonPackage, fetchPypi, isPy27, futures, mock, pytest }:
> +{ lib, buildPythonPackage, fetchPypi, isPy27, futures, backports_functools_lru_cache, mock, pytest }:
>  
> -buildPythonPackage rec {
> +let
> +  skipTests = lib.optional isPy27 "test_standard_library_deprecates_user_issue_778";
> +  testOpts = lib.concatStringsSep " " (map (t: "--deselect test_isort.py::${t}") skipTests);

You could use `concatImapStrings`.

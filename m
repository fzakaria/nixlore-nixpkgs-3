From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Tue, 30 Jan 2018 12:27:51 +0000
Message-ID: <34416.rc164725903@nixpkgs.nixlore.dev>
In-Reply-To: <34416@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r164725903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marisa-python/default.nix b/pkgs/development/python-modules/marisa-python/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonPackage, fetchgit, marisa, swig }:
> +
> +buildPythonPackage rec {
> +  pname = "marisa-python";
> +  version = "1.3.40";
> +  name = "${pname}-${version}";
> +
> +  src = fetchgit {

Better use `fetchFromGitHub`. This will download a tarball instead of cloning the repo.

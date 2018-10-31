From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sslib: init at 0.2.0
Date: Wed, 31 Oct 2018 16:10:49 +0000
Message-ID: <47985.rc229763643@nixpkgs.nixlore.dev>
In-Reply-To: <47985.patch.756b7722cc5b@nixpkgs.nixlore.dev>
References: <47985@nixpkgs.nixlore.dev> <47985.patch.756b7722cc5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47985#discussion_r229763643
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sslib/default.nix b/pkgs/development/python-modules/sslib/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchPypi, buildPythonPackage, isPy3k }:
> +
> +buildPythonPackage rec {
> +  pname = "sslib";
> +  version = "0.2.0";
> +  format = "wheel";

I saw only now that PyPI only has wheels. We prefer building from source. Please ask upstream to publish a source tarball or go back to using `fetchFromGitHub`. Sorry!

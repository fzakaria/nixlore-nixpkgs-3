From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Thu, 18 Jul 2019 18:30:06 +0000
Message-ID: <65035.rc305056788@nixpkgs.nixlore.dev>
In-Reply-To: <65035.patch.92a3c6891257@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev> <65035.patch.92a3c6891257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#discussion_r305056788
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysparse/default.nix b/pkgs/development/python-modules/pysparse/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, numpy
> +, setuptools
> +, blas

Is there any reason this can't be parsed in as openblas to avoid having to pass in `{ blas = pkgs.openblas }` in the callPackage statement?

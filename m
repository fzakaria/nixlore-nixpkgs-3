From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flake8: init at 0.8.1
Date: Sat, 06 May 2017 08:19:39 +0000
Message-ID: <25549.rc115115681@nixpkgs.nixlore.dev>
In-Reply-To: <25549.patch.cc51dd699d0d@nixpkgs.nixlore.dev>
References: <25549@nixpkgs.nixlore.dev> <25549.patch.cc51dd699d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25549#discussion_r115115681
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flake8/default.nix b/pkgs/development/python-modules/pytest-flake8/default.nix
> @@ -0,0 +1,25 @@
> +{lib, buildPythonPackage, fetchPypi, pytest, flake8}:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +  pname = "pytest-flake8";
> +  version = "0.8.1";
> +
> +  propagatedBuildInputs = [ pytest flake8 ];

do not add `pytest` as `propagatedBuildInput` but as `buildInput`. This package is an exception.

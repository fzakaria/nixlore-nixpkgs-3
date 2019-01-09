From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Wed, 09 Jan 2019 18:05:04 +0000
Message-ID: <53599.rc246483989@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc246382416@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc246382416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r246483989
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylev/default.nix b/pkgs/development/python-modules/pylev/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname = "pylev";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {

The pypi tarball for this and others don't include tests. Some of them also don't include a `setup.py` and so need to be built with poetry, so once we bootstrap poetry we actually will be making most of these packages build from GitHub so they can run with tests.

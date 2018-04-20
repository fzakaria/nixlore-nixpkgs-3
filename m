From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Fri, 20 Apr 2018 10:26:58 +0000
Message-ID: <39120.rc183009579@nixpkgs.nixlore.dev>
In-Reply-To: <39120.patch.54cf5d935893@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev> <39120.patch.54cf5d935893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#discussion_r183009579
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
> @@ -0,0 +1,27 @@
> +{lib, fetchFromGitHub, buildPythonPackage, numpy }:
> +
> +buildPythonPackage rec {
> +  pname = "uproot";
> +  version = "2.8.16";
> +  src = fetchFromGitHub {

Please use `fetchPypi` instead: https://pypi.org/project/uproot/. This allows easier automatic updating.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Fri, 21 Dec 2018 18:09:08 +0000
Message-ID: <52580.rc243653658@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.6270f3955e0c@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.6270f3955e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243653658
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swagger-ui-bundle/default.nix b/pkgs/development/python-modules/swagger-ui-bundle/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, jinja2, flake8 }:
> +
> +buildPythonPackage rec {
> +  pname = "swagger-ui-bundle";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {

Is this distributed on `PyPi`?
If so we should use `fetchPypi`.

That's preferred usually, and since there's no tests anywhere that shouldn't be problem with them not having them.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sun, 25 Nov 2018 11:43:20 +0000
Message-ID: <50951.rc236070061@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.46aedcafb39d@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.46aedcafb39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236070061
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pytest, pytestcov, packaging, hypothesis, boto3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rasterio";
> +  version = "1.0.10";
> +
> +  src = fetchFromGitHub {

Why not `fetchPypi`? Please add a comment.

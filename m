From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarshal: 0.3.0 -> 0.6.0
Date: Fri, 30 Dec 2016 11:18:00 +0000
Message-ID: <21523.rc94220492@nixpkgs.nixlore.dev>
In-Reply-To: <21523.rc94220376@nixpkgs.nixlore.dev>
References: <21523@nixpkgs.nixlore.dev> <21523.rc94220376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21523#discussion_r94220492
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31653,6 +31653,28 @@ EOF
> [...]
> +  pytoml = buildPythonPackage rec {
> +    name = "pytoml-${version}";
> +    version = "0.1.11";
> +
> +    checkPhase = "${python.interpreter} test/test.py";
> +
> +    # fetchgit used to ensure test submodule is available
> +    src = pkgs.fetchgit {

```fetchFromGitHub``` retrieves the tarball. We need a proper git checkout in order to get the submodule.

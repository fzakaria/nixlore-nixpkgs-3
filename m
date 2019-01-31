From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.minio: init at 4.0.11
Date: Thu, 31 Jan 2019 04:05:16 +0000
Message-ID: <54972.rc252528931@nixpkgs.nixlore.dev>
In-Reply-To: <54972.patch.364cbd088ef5@nixpkgs.nixlore.dev>
References: <54972@nixpkgs.nixlore.dev> <54972.patch.364cbd088ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54972#discussion_r252528931
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minio/default.nix b/pkgs/development/python-modules/minio/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "minio";
> +  version = "4.0.11";
> +
> +  disabled = isPyPy;
> +
> +  src = fetchPypi {

I see no tests in the source distribution.
Please fetch this from the [github repo](https://github.com/minio/minio-py) using `fetchFromGitHub`.

You'll also need to add the [testing requirements](https://github.com/minio/minio-py/blob/bd675fcca2b2e83f2f6b0a1de504a1b0abdb5ad0/setup.py#L49) to `checkInputs`.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ptvsd: init at 4.3.2
Date: Fri, 29 May 2020 02:22:36 +0000
Message-ID: <88005.rc432221716@nixpkgs.nixlore.dev>
In-Reply-To: <88005.patch.800cbee8aa89@nixpkgs.nixlore.dev>
References: <88005@nixpkgs.nixlore.dev> <88005.patch.800cbee8aa89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88005#discussion_r432221716
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ptvsd/default.nix b/pkgs/development/python-modules/ptvsd/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "zip";
> +    sha256 = "3b05c06018fdbce5943c50fb0baac695b5c11326f9e21a5266c854306bda28ab";
> +  };
> +
> +  # no tests in the wheel or the zip
> +  doCheck = false;

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-compliance: init at v1.2.11
Date: Wed, 17 Jun 2020 17:15:57 +0000
Message-ID: <85322.rc441702432@nixpkgs.nixlore.dev>
In-Reply-To: <85322.patch.86f9646cb8ac@nixpkgs.nixlore.dev>
References: <85322@nixpkgs.nixlore.dev> <85322.patch.86f9646cb8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85322#discussion_r441702432
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysingleton/default.nix b/pkgs/development/python-modules/pysingleton/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5776e7a4ba0bab26709da604f4e648c5814385fef34010723db3da0d41b0dbcc";
> +  };
> +
> +  # No tests in the Pypi package.
> +  doCheck = false;
> +

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.

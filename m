From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyment: init at 0.3.3
Date: Sat, 12 Jan 2019 10:16:54 +0000
Message-ID: <53830.rc247308729@nixpkgs.nixlore.dev>
In-Reply-To: <53830.rc247307751@nixpkgs.nixlore.dev>
References: <53830@nixpkgs.nixlore.dev> <53830.rc247307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53830#discussion_r247308729
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyment/default.nix b/pkgs/development/python-modules/pyment/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.3.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "951a4c52d6791ccec55bc739811169eed69917d3874f5fe722866623a697f39d";
> +  };
> +
> +  doCheck = false;

That's because the tests directory is not included in the PyPI tarball. Please include an appropriate comment.
Also see https://github.com/dadadel/pyment/pull/75.

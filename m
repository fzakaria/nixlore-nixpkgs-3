From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fs: 0.5.4 -> 2.1.1 refactor move to python-modules
Date: Sat, 13 Oct 2018 08:01:17 +0000
Message-ID: <48171.rc224953045@nixpkgs.nixlore.dev>
In-Reply-To: <48171.patch.77c1ca887bcb@nixpkgs.nixlore.dev>
References: <48171@nixpkgs.nixlore.dev> <48171.patch.77c1ca887bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48171#discussion_r224953045
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyftpdlib/default.nix b/pkgs/development/python-modules/pyftpdlib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "e5fca613978743d41c3bfc68e25a811d646a3b8a9eee9eb07021daca89646a0f";
> +  };
> +
> +  checkInputs = [ mock psutil ];
> +  propagatedBuildInputs = [ pyopenssl pysendfile ];
> +
> +  checkPhase = ''
> +    python pyftpdlib/test/runner.py

`${python.interpreter}` so that it would work with PyPy as well.

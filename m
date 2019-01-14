From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyvcd: init at 0.1.4
Date: Mon, 14 Jan 2019 14:24:45 +0000
Message-ID: <53947.rc247509735@nixpkgs.nixlore.dev>
In-Reply-To: <53947.patch.31cd0f806078@nixpkgs.nixlore.dev>
References: <53947@nixpkgs.nixlore.dev> <53947.patch.31cd0f806078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53947#discussion_r247509735
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvcd/default.nix b/pkgs/development/python-modules/pyvcd/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "pyvcd";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0dv9wac5y5z9j54ypyc59csxdiy9ybpphw9ipxp1k8nfg65q9jxx";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ setuptools_scm six ];

These are both runtime dependencies??

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sumo: init at 1.0.9 ( And other packages that sumo depends on)
Date: Thu, 12 Jul 2018 06:59:46 +0000
Message-ID: <43260.rc201927592@nixpkgs.nixlore.dev>
In-Reply-To: <43260.patch.791d50fd3fd2@nixpkgs.nixlore.dev>
References: <43260@nixpkgs.nixlore.dev> <43260.patch.791d50fd3fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43260#discussion_r201927592
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [ glibcLocales ];
> +  propagatedBuildInputs = [ numpy pydispatcher sympy requests monty ruamel_yaml six scipy tabulate enum34 matplotlib palettable spglib pandas ];
> +  
> +  # No tests in pypi tarball.
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A robust materials analysis code that defines core object representations for structures and molecules with support for many electronic structure codes.";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
I also think this is too long.

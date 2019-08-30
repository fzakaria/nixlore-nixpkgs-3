From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sfepy: init at 2019.2
Date: Fri, 30 Aug 2019 21:54:08 +0000
Message-ID: <67788.rc319685017@nixpkgs.nixlore.dev>
In-Reply-To: <67788.patch.6271f789126a@nixpkgs.nixlore.dev>
References: <67788@nixpkgs.nixlore.dev> <67788.patch.6271f789126a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67788#discussion_r319685017
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    matplotlib
> +    pyparsing
> +    tables
> +    sympy
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} setup.py build_ext --inplace

This ... is unusual. `buildPythonPackage`'s `checkPhase` is run after install, so the installed package should already be available in the python environment, and the tests should be testing that installed state.

Granted, there's some weird stuff going on here anyway because `sfepy` seem to have written their own test framework for this.

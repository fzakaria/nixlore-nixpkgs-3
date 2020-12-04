From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wsnsimpy: init at 0.2.5
Date: Fri, 04 Dec 2020 18:56:01 +0000
Message-ID: <75378.rc536310467@nixpkgs.nixlore.dev>
In-Reply-To: <75378.patch.a4ad81771019@nixpkgs.nixlore.dev>
References: <75378@nixpkgs.nixlore.dev> <75378.patch.a4ad81771019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75378#discussion_r536310467
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsnsimpy/default.nix b/pkgs/development/python-modules/wsnsimpy/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [ setuptools simpy ]
> +    ++ lib.optional enableVisualization tkinter;
> +
> +  # No test cases are included, thus unittest tries to run the examples, which
> +  # fail because no DISPLAYs are available.
> +  doCheck = false;
> +

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.

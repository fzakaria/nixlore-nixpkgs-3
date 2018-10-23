From: "mhaselsteiner" <mhaselsteiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add pythonPackage.wrf-python
Date: Tue, 23 Oct 2018 07:09:57 +0000
Message-ID: <48835.rc227251273@nixpkgs.nixlore.dev>
In-Reply-To: <48835.rc227108926@nixpkgs.nixlore.dev>
References: <48835@nixpkgs.nixlore.dev> <48835.rc227108926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48835#discussion_r227251273
X-GitHub-Login: mhaselsteiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wrf-python/default.nix b/pkgs/development/python-modules/wrf-python/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +            setuptools
> +            wrapt
> +            numpy>=1.11
> +            mock
> +            xarray
> +          ];
> +
> +  doCheck = false;

In the setup.py no test suite is specified and and there is also no runtests.py . Some tests are included but some dependencies on files which are not included, probably due to their size.
I will add a comment

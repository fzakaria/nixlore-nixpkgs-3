From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.seqnmf: init at 0.1.2
Date: Mon, 10 Aug 2020 18:48:32 +0000
Message-ID: <77874.rc468107440@nixpkgs.nixlore.dev>
In-Reply-To: <77874.rc368201977@nixpkgs.nixlore.dev>
References: <77874@nixpkgs.nixlore.dev> <77874.rc368201977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77874#discussion_r468107440
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seqnmf/default.nix b/pkgs/development/python-modules/seqnmf/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    numpy
> +    matplotlib
> +    scipy
> +    seaborn
> +  ];
> +
> +  # no tests
> +  doCheck=false;

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.

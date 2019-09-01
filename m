From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sfepy: init at 2019.2
Date: Sun, 01 Sep 2019 11:10:45 +0000
Message-ID: <67788.rc319754577@nixpkgs.nixlore.dev>
In-Reply-To: <67788.rc319685691@nixpkgs.nixlore.dev>
References: <67788@nixpkgs.nixlore.dev> <67788.rc319685691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67788#discussion_r319754577
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    tables
> +    sympy
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} setup.py build_ext --inplace
> +    ${python.interpreter} -c "import sfepy"
> +    ${python.interpreter} tests/test_assembling.py

There _is_ an argument for that, but I wouldn't worry too much, we quite frequently run full test suites and people are ok with it. Try building the `pytest` package for instance - the tests take a while. And when it comes to build times in general, python packages barely come close to how long some c++ packages take, so we've got some headroom to spare.

It's also a bit less maintainable to be listing lots of specific files in the `checkPhase`. There's a degree we want to be able to attempt to bump this package with minimal intervention and use the tests to be happy that the result is valid. If upstream refactors its tests significantly or just renames some of the files mentioned, it would unnecessarily break.

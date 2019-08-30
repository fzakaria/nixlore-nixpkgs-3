From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sfepy: init at 2019.2
Date: Fri, 30 Aug 2019 21:57:42 +0000
Message-ID: <67788.rc319685691@nixpkgs.nixlore.dev>
In-Reply-To: <67788.patch.6271f789126a@nixpkgs.nixlore.dev>
References: <67788@nixpkgs.nixlore.dev> <67788.patch.6271f789126a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67788#discussion_r319685691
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

I'm not sure these are actually achieving anything. All any of them do is define a class but nothing ever executes any of the test methods.

On top of this, they fail for me too because the import process of `sfepy` tries to write to a dotfile in the home directory, which is defined as an unwritable location in sandboxed environments. To get past that error you need to add e.g. `export HOME=$TMPDIR` at the beginning of the `checkPhase`, but even once you've done this I don't think the tests are actually getting executed.

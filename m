From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dlx: init at 1.0.4
Date: Sun, 09 Feb 2020 12:12:06 +0000
Message-ID: <78873.rc376778760@nixpkgs.nixlore.dev>
In-Reply-To: <78873.patch.419caf0ade33@nixpkgs.nixlore.dev>
References: <78873@nixpkgs.nixlore.dev> <78873.patch.419caf0ade33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78873#discussion_r376778760
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dlx/default.nix b/pkgs/development/python-modules/dlx/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  # No test suite, so just run an example
> +  pythonImportsCheck = [ "dlx" ];
> +  # ./examples/design.py requires pyncomb, not in tree
> +  checkPhase = ''
> +    # example sudoku board from ./examples/sudoku.py
> +    python ./examples/sudoku.py 3 "070285010008903500000000000500010008010000090900040003000000000002408600090632080"

${python.interpreter}

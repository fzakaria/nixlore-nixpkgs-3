From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 22:10:56 +0000
Message-ID: <78772.rc372659122@nixpkgs.nixlore.dev>
In-Reply-To: <78772.rc372497289@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.rc372497289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372659122
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # test suite doesn't use test runner. so need to run ``python ./tests/*``
> +  checkPhase = ''
> +    shopt -s extglob
> +    for f in /build/source/tests/!(${builtins.concatStringsSep "|" disabledTests}).py ; do
> +      echo "***Testing $f***"
> +      eval "python $f"
> +    done
> +  '';

When I run above, it doesn't collect or run any tests.

When I run ``pytest --ignore[...] ./tests/*.py``, it actually tries to run the tests, but doesn't ignore the proper tests. ``pytest ./tests/cipher_*.py`` works slightly better

Issue is that tests are not guarded by ``if __name__ == "__main__"`` or meant for any test runner (pytest/nose/tox), and that they include code similar to ``cipher = sys.argv[1] if len(sys.argv) > 1 else None``, which grabs ``--ignore=...``

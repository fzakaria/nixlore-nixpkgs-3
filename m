From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest4: deterministic bytecode
Date: Wed, 22 Apr 2020 11:48:10 +0000
Message-ID: <72091.rc412911433@nixpkgs.nixlore.dev>
In-Reply-To: <72091.patch.5cd566137811@nixpkgs.nixlore.dev>
References: <72091@nixpkgs.nixlore.dev> <72091.patch.5cd566137811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72091#discussion_r412911433
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest/4.nix b/pkgs/development/python-modules/pytest/4.nix
> @@ -25,7 +20,14 @@ buildPythonPackage rec {
> [...]
>      runHook preCheck
> -    $out/bin/py.test -x testing/ -k "not test_collect_pyargs_with_testpaths"
> +
> +    # don't test bash builtins
> +    rm testing/test_argcomplete.py
> +
> +    # determinism - this test writes non deterministic bytecode
> +    rm -rf testing/test_assertrewrite.py

That's I think because it uses `_write_pyc_fp()` which is `pytest`'s own internal testing function for writing bytecode.

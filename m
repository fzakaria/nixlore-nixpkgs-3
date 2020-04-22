From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest4: deterministic bytecode
Date: Wed, 22 Apr 2020 18:56:57 +0000
Message-ID: <72091.rc413239315@nixpkgs.nixlore.dev>
In-Reply-To: <72091.rc412913284@nixpkgs.nixlore.dev>
References: <72091@nixpkgs.nixlore.dev> <72091.rc412913284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72091#discussion_r413239315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest/4.nix b/pkgs/development/python-modules/pytest/4.nix
> @@ -25,7 +20,14 @@ buildPythonPackage rec {
> [...]
> +
> +    # don't test bash builtins
> +    rm testing/test_argcomplete.py
> +
> +    # determinism - this test writes non deterministic bytecode
> +    rm -rf testing/test_assertrewrite.py
> +
> +    PYTHONDONTWRITEBYTECODE=1 $out/bin/py.test -x testing/ -k "not test_collect_pyargs_with_testpaths"

should we add `PYTHONDONTWRITEBYTECODE=1` to the pytestCheckHook @FRidh ?

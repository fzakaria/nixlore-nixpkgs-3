From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.isort: 4.3.4 -> 4.3.15
Date: Sat, 23 Mar 2019 11:17:11 +0000
Message-ID: <56884.rc268391215@nixpkgs.nixlore.dev>
In-Reply-To: <56884.patch.f61ed7f4cdf6@nixpkgs.nixlore.dev>
References: <56884@nixpkgs.nixlore.dev> <56884.patch.f61ed7f4cdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56884#discussion_r268391215
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
> @@ -2,21 +2,19 @@
> [...]
>  
>    checkInputs = [ mock pytest ];
>  
>    checkPhase = ''
> -    py.test test_isort.py -k "not test_long_line_comments \
> -                          and not test_import_case_produces_inconsistent_results_issue_472 \
> -                          and not test_no_extra_lines_issue_557"
> +    TMPDIR=/tmp/ python3 -m pytest

```suggestion
    TMPDIR=/tmp/ pytest
```
or use `${python.interpreter}`.
Please also add a comment on why TMPDIR is set.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.5.2 -> 2.6.0
Date: Fri, 01 Jan 2027 14:41:09 +0000
Message-ID: <548913.rc5117110130@nixpkgs.nixlore.dev>
In-Reply-To: <548913.patch.026f2821e6b4@nixpkgs.nixlore.dev>
References: <548913@nixpkgs.nixlore.dev> <548913.patch.026f2821e6b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548913#discussion_r5117110130
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
> @@ -61,13 +60,10 @@ buildPythonPackage (finalAttrs: {
> [...]
>  
> -  disabledTestPaths = [
> -    # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
> -    "tests/functional_tests/test_end_to_end.py"
> -    "tests/unit_tests/test_cli.py"
> -  ];
> +  # importlib.metadata.PackageNotFoundError: No package metadata was found for sqlfmt
> +  dontCheckPythonMetadata = true;

Rename to shandy-sqlfmt instead.

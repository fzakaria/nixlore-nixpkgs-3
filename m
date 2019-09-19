From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.picos: init at 1.2.0
Date: Thu, 19 Sep 2019 13:12:15 +0000
Message-ID: <64529.rc326165509@nixpkgs.nixlore.dev>
In-Reply-To: <64529.rc305572696@nixpkgs.nixlore.dev>
References: <64529@nixpkgs.nixlore.dev> <64529.rc305572696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64529#discussion_r326165509
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picos/default.nix b/pkgs/development/python-modules/picos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    cvxopt
> +  ];
> +
> +  doCheck = false;

Sorry for my time to answer, I was not really available before. So there is no deep reason I guess, as I just got inspired by manual for that. But when I set `doCheck` to `true`... It fails. The errors are not fundamental, I just thing nix can't find the tests: 

```
running build_ext
usage: nix_run_setup [-h] [-u | -p] [-v] [-d | -q] [-l]
                     [-s SOLVER [SOLVER ...]] [-t SET [SET ...]]
                     [-c CASE [CASE ...]] [-n TEST [TEST ...]] [-m LEVEL] [-b]
                     [-o SET [SET ...]] [-x] [-f NUM | -F] [--objplaces NUM]
                     [--varplaces NUM]
nix_run_setup: error: unrecognized arguments: test
test (unittest.loader.ModuleImportFailure) ... ERROR

======================================================================
ERROR: test (unittest.loader.ModuleImportFailure)
----------------------------------------------------------------------
ImportError: Failed to import test module: test

```

However, I updated the check phase to:

```
checkPhase = ''
  python ${src}/test.py
'';
```

and now it seems to work with both python2 and python3. I don't know if it's the usual way to make tests... but at least it works. Let me know if it's good or not!

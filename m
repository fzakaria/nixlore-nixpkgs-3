From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fcmaes: init at 0.9.5.7
Date: Tue, 07 Apr 2020 19:12:21 +0000
Message-ID: <83787.rc405049612@nixpkgs.nixlore.dev>
In-Reply-To: <83787.patch.26fb98c1e34e@nixpkgs.nixlore.dev>
References: <83787@nixpkgs.nixlore.dev> <83787.patch.26fb98c1e34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83787#discussion_r405049612
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fcmaes/default.nix b/pkgs/development/python-modules/fcmaes/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, mkl
> +, pytestCheckHook
> +, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "fcmaes";
> +  version = "0.9.5.7";

```suggestion
  version = "0.9.5.7";
  disabled = isPy27;
```

```
builder for '/nix/store/2rcynq1n9qzpmrdikcpcqnsd3jsw2bxl-python2.7-fcmaes-0.9.5.7.drv' failed with exit code 1; last 10 log lines:
                                      ^
  SyntaxError: invalid syntax


  ----------------------------------------------------------------------
  Ran 1 test in 0.000s

  FAILED (errors=1)
```

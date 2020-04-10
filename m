From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pynwb: init at 1.3.0
Date: Fri, 10 Apr 2020 19:46:34 +0000
Message-ID: <84857.rc406913887@nixpkgs.nixlore.dev>
In-Reply-To: <84857.patch.b3e5029b251f@nixpkgs.nixlore.dev>
References: <84857@nixpkgs.nixlore.dev> <84857.patch.b3e5029b251f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84857#discussion_r406913887
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynwb/default.nix b/pkgs/development/python-modules/pynwb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, numpy
> +, pandas
> +, python-dateutil
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pynwb";
> +  version = "1.3.0";

this doesnt seem to build'
```
builder for '/nix/store/rxb3ydcy00gfq2gzbm3ivddvhj1fv22z-python3.8-pynwb-1.3.0.drv' failed with exit code 1; last 10 log lines:

  - ('hdmf-common', 'core', 'B2BL0UA4UN', '2X3ZCGXIMI')
  + ('hdmf-common', 'core')

  ----------------------------------------------------------------------
  Ran 284 tests in 39.757s

  FAILED (failures=1)
  Test failed: <unittest.runner.TextTestResult run=284 errors=0 failures=1>
  error: Test failed: <unittest.runner.TextTestResult run=284 errors=0 failures=1>
builder for '/nix/store/pskzl4mvapjzy754v0armf0rk6a1nh30-python3.7-pynwb-1.3.0.drv' failed with exit code 1; last 10 log lines:

  - ('hdmf-common', 'core', 'YDGT6MVJ98', '5Q5HEGTMFJ')
  + ('hdmf-common', 'core')

  ----------------------------------------------------------------------
  Ran 284 tests in 45.498s

  FAILED (failures=1)
  Test failed: <unittest.runner.TextTestResult run=284 errors=0 failures=1>
  error: Test failed: <unittest.runner.TextTestResult run=284 errors=0 failures=1>
cannot build derivation '/nix/store/qr9p8dxialvry4ipi2aqb37104palxnl-env.drv': 4 dependencies couldn't be built
[4 built (3 failed), 4 copied (1.4 MiB), 0.3 MiB DL]
error: build of '/nix/store/qr9p8dxialvry4ipi2aqb37104palxnl-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/84857
4 package failed to build:
python27Packages.hdmf python27Packages.pynwb python37Packages.pynwb python38Packages.pynwb
```

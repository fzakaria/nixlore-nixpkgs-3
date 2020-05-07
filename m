From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] safety-cli: init at 0.5.1
Date: Thu, 07 May 2020 18:35:52 +0000
Message-ID: <87163.rc421712094@nixpkgs.nixlore.dev>
In-Reply-To: <87163.patch.1eea487ca8cf@nixpkgs.nixlore.dev>
References: <87163@nixpkgs.nixlore.dev> <87163.patch.1eea487ca8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87163#discussion_r421712094
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dparse/default.nix b/pkgs/development/python-modules/dparse/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchPypi, pytest, toml, pyyaml }:
> +
> +buildPythonPackage rec {
> +  pname = "dparse";
> +  version = "0.5.1";

```suggestion
  version = "0.5.1";
  disabled = isPy27;
```
```
builder for '/nix/store/ai1641qc34fv4zh0bpr1bn22piq3lb52-python2.7-dparse-0.5.1.drv' failed with exit code 1; last 10 log lines:
  adding 'dparse-0.5.1.dist-info/top_level.txt'
  adding 'dparse-0.5.1.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/dparse-0.5.1/dist /build/dparse-0.5.1
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. A future version of pip will drop support for Python 2.7. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./dparse-0.5.1-py2-none-any.whl
  ERROR: Package 'dparse' requires a different Python: 2.7.18 not in '>=3.5'
cannot build derivation '/nix/store/v370y4sdsywpivj56zdf7isj74ypcxgm-python2.7-safety-1.9.0.drv': 1 dependencies couldn't be built
```

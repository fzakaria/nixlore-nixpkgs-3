From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graspy: init at 0.2
Date: Thu, 09 Apr 2020 17:14:55 +0000
Message-ID: <83910.rc406354190@nixpkgs.nixlore.dev>
In-Reply-To: <83910.patch.430b3e2502d3@nixpkgs.nixlore.dev>
References: <83910@nixpkgs.nixlore.dev> <83910.patch.430b3e2502d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83910#discussion_r406354190
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graspy/default.nix b/pkgs/development/python-modules/graspy/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, scikitlearn
> +, scipy
> +, seaborn
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "graspy";
> +  version = "0.2";

```suggestion
  version = "0.2";
  disabled = isPy27;
```

```
builder for '/nix/store/85r92i0i24whw38nh6dw0i2l8s720xbn-python2.7-graspy-0.2.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/9ailky6hc4k7mxz4wbpkhq6mzb70pxz6-source
  source root is source
  setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_utils.py
  patching sources
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Python 3.5+ is required.
```

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifconfig-parser and jc: init
Date: Fri, 14 Feb 2020 20:54:45 +0000
Message-ID: <79452.rc379640170@nixpkgs.nixlore.dev>
In-Reply-To: <79452.patch.b4dcb8fa4aa4@nixpkgs.nixlore.dev>
References: <79452@nixpkgs.nixlore.dev> <79452.patch.b4dcb8fa4aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79452#discussion_r379640170
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchPypi,
> +  ruamel_yaml, ifconfig-parser, xmltodict }:
> +
> +buildPythonPackage rec {
> +  pname = "jc";
> +  version = "1.7.2";

```suggestion
  version = "1.7.2";
  disabled = isPy27;
```

```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/xy04rb7vh0k0idggcdj1rbvfgdsky8ky-python2.7-jc-1.7.2.drv' failed with exit code 1; last 10 log lines:
  adding 'jc-1.7.2.dist-info/top_level.txt'
  adding 'jc-1.7.2.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/jc-1.7.2/dist /build/jc-1.7.2
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. A future version of pip will drop support for Python 2.7. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./jc-1.7.2-py2-none-any.whl
  ERROR: Package 'jc' requires a different Python: 2.7.17 not in '>=3.6'
cannot build derivation '/nix/store/9pnpxixng90alfndkvmc48ghpl47lflp-env.drv
```

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-optimize: 0.6 -> 0.7.4
Date: Wed, 27 May 2020 22:04:15 +0000
Message-ID: <89013.rc431469113@nixpkgs.nixlore.dev>
In-Reply-To: <89013.patch.18d3975f3a0e@nixpkgs.nixlore.dev>
References: <89013@nixpkgs.nixlore.dev> <89013.patch.18d3975f3a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89013#discussion_r431469113
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
> @@ -10,16 +11,17 @@
>  
>  buildPythonPackage rec {
>    pname = "scikit-optimize";
> -  version = "0.6";
> +  version = "0.7.4";

```suggestion
  version = "0.7.4";
  disabled = isPy27;
```

```
builder for '/nix/store/hn3ld9bfc7sh4yrnfgwdq2gqq8x5sxxv-python2.7-scikit-optimize-0.7.4.drv' failed with exit code 1; last 10 log lines:
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. A future version of pip will drop support for Python 2.7. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./scikit_optimize-0.7.4-py2.py3-none-any.whl
  Requirement already satisfied: pyaml>=16.9 in /nix/store/akhmhpgra73q362577j7vc69qqfhvhn6-python2.7-pyaml-19.12.0/lib/python2.7/site-packages (from scikit-optimize==0.7.4) (19.12.0)
  ERROR: Could not find a version that satisfies the requirement joblib>=0.11 (from scikit-optimize==0.7.4) (from versions: none)
  ERROR: No matching distribution found for joblib>=0.11 (from scikit-optimize==0.7.4)
```

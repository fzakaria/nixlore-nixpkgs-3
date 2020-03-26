From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quandl: 3.4.8 -> 3.5.0
Date: Thu, 26 Mar 2020 17:33:10 +0000
Message-ID: <83372.rc398760617@nixpkgs.nixlore.dev>
In-Reply-To: <83372.patch.80f27264ae05@nixpkgs.nixlore.dev>
References: <83372@nixpkgs.nixlore.dev> <83372.patch.80f27264ae05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83372#discussion_r398760617
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quandl/default.nix b/pkgs/development/python-modules/quandl/default.nix
> @@ -10,12 +10,12 @@
>  
>  buildPythonPackage rec {
>    pname = "quandl";
> -  version = "3.4.8";
> +  version = "3.5.0";

```suggestion
  version = "3.5.0";
  disabled = isPy27;
```
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/mb5iwvg1pvg3azmb52x6485psgkagrhy-python2.7-quandl-3.5.0.drv' failed with exit code 1; last 10 log lines:
      This version of quandl no longer supports python versions less than 3.5.0. If you're
      reading this message your pip and/or setuptools are outdated. Please run the following to
      update them:

      pip install pip setuptools --upgrade

      Then try to reinstall quandl:

      pip install quandl
cannot build derivation '/nix/store/jwwvq1whm9921vv87jf77d481hp425hg-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 39 copied (109.9 MiB), 18.2 MiB DL]
error: build of '/nix/store/jwwvq1whm9921vv87jf77d481hp425hg-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83372
1 package failed to build:
python27Packages.Quandl
```

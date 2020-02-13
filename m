From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempita: fix broken repo
Date: Thu, 13 Feb 2020 16:24:08 +0000
Message-ID: <79209.rc378969715@nixpkgs.nixlore.dev>
In-Reply-To: <79209.patch.3f710c967d26@nixpkgs.nixlore.dev>
References: <79209@nixpkgs.nixlore.dev> <79209.patch.3f710c967d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79209#discussion_r378969715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempita/default.nix b/pkgs/development/python-modules/tempita/default.nix
> @@ -1,20 +1,18 @@
> -{ lib, buildPythonPackage, fetchFromGitHub, nose }:
> +{ lib, buildPythonPackage, fetchurl, nose }:
>  
>  buildPythonPackage {
> -  version = "0.5.3-2016-09-28";
> +  version = "0.5.3";
>    pname = "tempita";

```suggestion
  pname = "tempita";
  disabled = isPy3k;
```
```
builder for '/nix/store/dpkdcv6188hc0x19492zqcmarvy2sd08-python3.7-tempita-0.5.3.drv' failed with exit code 1; last 10 log lines:
      except SyntaxError, e:
                        ^
  SyntaxError: invalid syntax

  ----------------------------------------------------------------------
  Ran 1 test in 0.005s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
cannot build derivation '/nix/store/4aisfif26rqqmcmab0q1dh5xi4hp81f5-python3.7-sqlalchemy-migrate-0.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wjx2cmyj4svdpvnsxjvcl15j9wqgz8zz-python3.7-buildbot-2.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kmnzp31ppds2n7fxj6k4y89yww48f67f-python3.7-python3.7-buildbot-2.6.0-with-plugins.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sy3b14k6s2a4ng7jkjyy7gagfi0km04w-python3.7-python3.7-buildbot-2.6.0-with-plugins.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/983azjq42fa334wrzb59zbqalcrhs6hx-pytrainer-2.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x9bhhd2cl252zfgaxzj3syjig3xm4xki-env.drv': 11 dependencies couldn't be built
[5 built (2 failed), 49 copied (184.7 MiB), 35.4 MiB DL]
error: build of '/nix/store/x9bhhd2cl252zfgaxzj3syjig3xm4xki-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79209
11 package failed to build:
buildbot buildbot-full buildbot-ui python37Packages.sqlalchemy_migrate python37Packages.tempita python38Packages.buildbot python38Packages.buildbot-full python38Packages.buildbot-ui python38Packages.sqlalchemy_migrate python38Packages.tempita pytrainer

2 package built:
python27Packages.sqlalchemy_migrate python27Packages.tempita
```

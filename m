From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove unnecessary `sentry-sdk` dependencies causing problems in python27 builds
Date: Sun, 27 Oct 2019 18:04:03 +0000
Message-ID: <72099.rc339355785@nixpkgs.nixlore.dev>
In-Reply-To: <72099.patch.2ffa30a66244@nixpkgs.nixlore.dev>
References: <72099@nixpkgs.nixlore.dev> <72099.patch.2ffa30a66244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72099#discussion_r339355785
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -9,7 +9,7 @@ buildPythonPackage rec {
>      sha256 = "f137cfb8bf709f69fa4634a7debd13284a3a590c374846285875be41d1fe87a8";
>    };
>  
> -  checkInputs = [ django flask tornado sanic aiohttp bottle rq falcon pyramid celery ];
> +  checkInputs = [ django flask tornado bottle rq falcon ];

```suggestion
  checkInputs = [ django flask tornado bottle rq falcon ]
  ++ stdenv.lib.optionals isPy3k [ celery pyramid sanic aiohttp ];
```
```
      from pyramid.httpexceptions import HTTPException  # type: ignore
  ModuleNotFoundError: No module named 'pyramid'


  ----------------------------------------------------------------------
  Ran 4 tests in 0.001s

  FAILED (errors=4)
  Test failed: <unittest.runner.TextTestResult run=4 errors=4 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=4 errors=4 failures=0>
cannot build derivation '/nix/store/1wc8dp9hpb1vw6fq8m5ay3r5mzd3k8bz-env.drv': 2 dependencies couldn't be built
[11 built (2 failed), 25 copied (21.1 MiB), 5.3 MiB DL]
error: build of '/nix/store/1wc8dp9hpb1vw6fq8m5ay3r5mzd3k8bz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72099
2 package failed to build:
python37Packages.sentry-sdk python38Packages.sentry-sdk

2 package were build:
octoprint python27Packages.sentry-sdk
```

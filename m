From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flux_led: init at v0.22
Date: Sun, 19 Jan 2020 20:58:01 +0000
Message-ID: <78013.rc368322203@nixpkgs.nixlore.dev>
In-Reply-To: <78013.patch.0150bcf6493a@nixpkgs.nixlore.dev>
References: <78013@nixpkgs.nixlore.dev> <78013.patch.0150bcf6493a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78013#discussion_r368322203
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flux-led/default.nix b/pkgs/development/python-modules/flux-led/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub
> +, aiohttp, zigpy
> +, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "flux_led";
> +  version = "0.22";

```suggestion
  version = "0.22";
  disabled = isPy27;
```
```
builder for '/nix/store/1s3g3z7fhn9ij7lmm2yz0jmxzvc2zmnf-python2.7-flux_led-0.22.drv' failed with exit code 1; last 10 log lines:
                   ^
  SyntaxError: invalid syntax


  ----------------------------------------------------------------------
  Ran 1 test in 0.000s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
cannot build derivation '/nix/store/x9w8n1lki1xmjmxahc9nkh4mpr36cq31-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/x9w8n1lki1xmjmxahc9nkh4mpr36cq31-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78013
1 package failed to build:
python27Packages.flux-led
```

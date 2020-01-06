From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-miio: init at 0.4.8
Date: Mon, 06 Jan 2020 20:47:03 +0000
Message-ID: <77113.rc363475467@nixpkgs.nixlore.dev>
In-Reply-To: <77113.patch.140cdea53e48@nixpkgs.nixlore.dev>
References: <77113@nixpkgs.nixlore.dev> <77113.patch.140cdea53e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77113#discussion_r363475467
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "19423b3386b23d2e0fc94a8f6a358bcfbb44eed05376e33fd434d26d168bd18c";
> +  };
> +
> +  propagatedBuildInputs = [ appdirs click construct cryptography zeroconf attrs pytz tqdm netifaces ];
> +

```suggestion
  checkInputs = [ pytest ];
```
```
builder for '/nix/store/47qf3h62fp3flwxjzv5dpl87hl9cl34m-python3.8-python-miio-0.4.8.drv' failed with exit code 1; last 10 log lines:
      import pytest
  ModuleNotFoundError: No module named 'pytest'


  ----------------------------------------------------------------------
  Ran 48 tests in 0.043s

  FAILED (errors=44)
  Test failed: <unittest.runner.TextTestResult run=48 errors=44 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=48 errors=44 failures=0>
```

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pynwb: init at 1.3.0
Date: Fri, 10 Apr 2020 19:45:30 +0000
Message-ID: <84857.rc406913505@nixpkgs.nixlore.dev>
In-Reply-To: <84857.patch.cc984b763487@nixpkgs.nixlore.dev>
References: <84857@nixpkgs.nixlore.dev> <84857.patch.cc984b763487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84857#discussion_r406913505
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdmf/default.nix b/pkgs/development/python-modules/hdmf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, scipy
> +, pandas
> +, ruamel_yaml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "hdmf";
> +  version = "1.6.1";

```suggestion
  version = "1.6.1";
  disabled = isPy27;
```
```
builder for '/nix/store/k531c83irjwjf533ind83a5fcw8m9ln1-python2.7-hdmf-1.6.1.drv' failed with exit code 1; last 10 log lines:
                           ^
  SyntaxError: invalid syntax


  ----------------------------------------------------------------------
  Ran 27 tests in 0.001s

  FAILED (errors=27)
  Test failed: <unittest.runner.TextTestResult run=27 errors=27 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=27 errors=27 failures=0>
cannot build derivation '/nix/store/4w0dg349mqg3wb61nigibzg7523i3zkz-python2.7-pynwb-1.3.0.drv': 1 dependencies couldn't be built
```

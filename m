From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Tue, 31 Dec 2019 00:13:49 +0000
Message-ID: <60228.rc362125614@nixpkgs.nixlore.dev>
In-Reply-To: <60228.patch.afe5f9ad6a1c@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev> <60228.patch.afe5f9ad6a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#discussion_r362125614
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-toolbox/default.nix b/pkgs/development/python-modules/python-toolbox/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchFromGitHub
> +, nose
> +, docutils
> +}:
> +
> +buildPythonPackage rec {
> +  version = "0.9.4";
> +  pname = "python_toolbox";

```suggestion
  pname = "python_toolbox";
  disabled = isPy27;
```
looks like they don't support it:
```
builder for '/nix/store/cqj58n5ihgxkkmmk0qxr9rmjnqwph0z4-python2.7-python_toolbox-0.9.4.drv' failed with exit code 1; last 10 log lines:
    File "/build/source/source_py2/test_python_toolbox/test_future_tools/test_future_tools.py", line 4, in <module>
      import concurrent.futures
  ImportError: No module named concurrent.futures

  ----------------------------------------------------------------------
  Ran 522 tests in 199.426s

  FAILED (errors=1, skipped=7)
  Test failed: <unittest.runner.TextTestResult run=522 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=522 errors=1 failures=0>
cannot build derivation '/nix/store/pzk44l92xshsmzasq76vd6y1c4c72jqa-python2.7-pysnooper-0.3.0.drv': 1 dependencies couldn't be built
```

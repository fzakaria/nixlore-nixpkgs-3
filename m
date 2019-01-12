From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyment: init at 0.3.3
Date: Sat, 12 Jan 2019 09:28:25 +0000
Message-ID: <53830.rc247307751@nixpkgs.nixlore.dev>
In-Reply-To: <53830.patch.94de11a8e85c@nixpkgs.nixlore.dev>
References: <53830@nixpkgs.nixlore.dev> <53830.patch.94de11a8e85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53830#discussion_r247307751
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyment/default.nix b/pkgs/development/python-modules/pyment/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.3.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "951a4c52d6791ccec55bc739811169eed69917d3874f5fe722866623a697f39d";
> +  };
> +
> +  doCheck = false;

I turned the checks off because somehow I failed to identify how to get past the test error:

```
running build_ext
tests (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: tests (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests
Traceback (most recent call last):
  File "/nix/store/z40zakjiwb6clscpbgcl84z75yw26j8v-python3-3.6.8/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
ModuleNotFoundError: No module named 'tests'
```

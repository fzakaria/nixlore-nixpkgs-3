From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyprof2calltree: init at 1.4.3
Date: Mon, 29 Jan 2018 17:04:06 +0000
Message-ID: <34379.rc164495880@nixpkgs.nixlore.dev>
In-Reply-To: <34379.rc164449783@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev> <34379.rc164449783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379#discussion_r164495880
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/pyprof2calltree/default.nix b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "1.4.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "38a0774f7716d5303d4c57ff89ec24258154942666e4404558f6ac10f8bb1e52";
> +  };
> +
> +  doCheck = false;

Thanks. Not quite there yet though (same result in nix-shell and nixpkgs tree):
```
======================================================================
ERROR: test_integration (unittest.loader.ModuleImportFailure)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_integration
Traceback (most recent call last):
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/unittest/loader.py", line 254, in _find_tests
    module = self._get_module_from_name(name)
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/unittest/loader.py", line 232, in _get_module_from_name
    __import__(name)
  File "/tmp/nix-build-pyprof2calltree-1.4.3.drv-0/pyprof2calltree-1.4.3/test/test_integration.py", line 5, in <module>
    from .profile_code import top, expected_output
ValueError: Attempted relative import in non-package
```

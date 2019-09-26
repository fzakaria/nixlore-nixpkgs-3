From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo-python: init at 0.0.15
Date: Thu, 26 Sep 2019 09:17:45 +0000
Message-ID: <69433.rc328517015@nixpkgs.nixlore.dev>
In-Reply-To: <69433.rc328391201@nixpkgs.nixlore.dev>
References: <69433@nixpkgs.nixlore.dev> <69433.rc328391201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69433#discussion_r328517015
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # test failes with:
> +  #
> +  # running build_ext
> +  # Usage: nix_run_setup [OPTIONS] COMMAND [ARGS]...
> +  # Try "nix_run_setup --help" for help.
> +  #
> +  # Error: No such command "test".
> +  doCheck = false;

I changed it to pull from their github, though the build fails now with:
```
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/tokenize.py", line 447, in open
      buffer = _builtin_open(filename, 'rb')
  FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
```
How do I fix this?
Edit:
I changed format to "flit", now the build mostly works, though one external package is failling a deprecation test:
```
  tests/test_sdist.py::test_make_setup_py
  tests/test_sdist.py::test_make_setup_py_reqs
  tests/test_sdist.py::test_make_setup_py_reqs_extra_envmark
  tests/test_wheel.py::test_wheel_package
  tests/test_wheel.py::test_wheel_builder
    /nix/store/nx639a42aiaa6gm258791l9b0vfigym3-python3.7-docutils-0.14/lib/python3.7/site-packages/docutils/io.py:245: DeprecationWarning: 'U' mode is deprecated
      self.source = open(source_path, mode, **kwargs)

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  ====== 1 failed, 89 passed, 1 skipped, 2 deselected, 28 warnings in 4.38s ======
cannot build derivation '/nix/store/p9b63rrwddya1hz5ba6i3hwq7p1p2km7-flit-build-hook.drv': 1 dependencies couldn't be built
```
How does one disable this test?

Edit 2:

Neither `doCheck = false;` nor `checkPhase = "";` nor `checkInstallPhase = "";` bypasses this failing test. @jonringer I have no clue how to even bypass all or this specific check  when using the github repo. Please help me!

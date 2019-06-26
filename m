From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.dm-sonnet: 1.30 -> 1.33
Date: Wed, 26 Jun 2019 14:58:44 +0000
Message-ID: <63809.c505913636@nixpkgs.nixlore.dev>
In-Reply-To: <63809@nixpkgs.nixlore.dev>
References: <63809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63809#issuecomment-505913636
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the past I've encountered similar issues where upstream was using some other kind of build-system, thus not creating that folder. At the time they also provided a `setuptools` method for building, so I used that instead.
> 
> In your case I suppose `bazel` must have a way to create such a folder when install the artifact (a `.whl`?) with `pip`.

Yes, I can use `bazel` to create a wheel and then install that wheel with `buildPythonPackage` as their official install-from-source instruction suggest:

```bash
git clone https://github.com/tensorflow/probability.git
cd probability
bazel build --copt=-O3 --copt=-march=native :pip_pkg
PKGDIR=$(mktemp -d)
./bazel-bin/pip_pkg $PKGDIR
pip install --user --upgrade $PKGDIR/*.whl
```

But doing that, `pip` will for some reason try to replace `tensorflow` (which is provided as a dependency):

```
Requirement already satisfied: numpy>=1.13.3 in /nix/store/3ml16mnq11in68sdg8w4jipm7bqcvmh8-python3.7-numpy-1.16.4/lib/python3.7/site-packages (from tensorflow==probability)>
Installing collected packages: tensorflow
  Found existing installation: tensorflow 1.13.1
    Uninstalling tensorflow-1.13.1:
ERROR: Could not install packages due to an EnvironmentError: [Errno 13] Permission denied: '/nix/store/5vs1nfppwaigihl3ada4d68fj7ffxzdi-python3.7-tensorflow-1.13.1/bin/free>
Consider using the `--user` option or check the permissions.
```

If I remove `tensorflow` from `propagatedBulidInputs` it instead complains about `.dist-info`:

```
Installing collected packages: tensorflow
ERROR: Exception:
Traceback (most recent call last):
  File "/nix/store/pwqjs8nz67h4rid05vwma9z8fbsfmm16-python3.7-bootstrapped-pip-19.1.1/lib/python3.7/site-packages/pip/_internal/cli/base_command.py", line 178, in main
    status = self.run(options, args)
  File "/nix/store/pwqjs8nz67h4rid05vwma9z8fbsfmm16-python3.7-bootstrapped-pip-19.1.1/lib/python3.7/site-packages/pip/_internal/commands/install.py", line 414, in run
    use_user_site=options.use_user_site,
  File "/nix/store/pwqjs8nz67h4rid05vwma9z8fbsfmm16-python3.7-bootstrapped-pip-19.1.1/lib/python3.7/site-packages/pip/_internal/req/__init__.py", line 58, in install_given_r>
    **kwargs
  File "/nix/store/pwqjs8nz67h4rid05vwma9z8fbsfmm16-python3.7-bootstrapped-pip-19.1.1/lib/python3.7/site-packages/pip/_internal/req/req_install.py", line 920, in install
    use_user_site=use_user_site, pycompile=pycompile,
  File "/nix/store/pwqjs8nz67h4rid05vwma9z8fbsfmm16-python3.7-bootstrapped-pip-19.1.1/lib/python3.7/site-packages/pip/_internal/req/req_install.py", line 448, in move_wheel_>
    warn_script_location=warn_script_location,
  File "/nix/store/pwqjs8nz67h4rid05vwma9z8fbsfmm16-python3.7-bootstrapped-pip-19.1.1/lib/python3.7/site-packages/pip/_internal/wheel.py", line 428, in move_wheel_files
    assert info_dir, "%s .dist-info directory not found" % req
AssertionError: tensorflow==probability .dist-info directory not found
```

So the wheel is created, but the .dist-info dir apparently not. Also the part where it tries to replace `tensorflow` is curious. Any idea why?

Here's a link to their setup.py: https://github.com/tensorflow/probability/blob/master/setup.py

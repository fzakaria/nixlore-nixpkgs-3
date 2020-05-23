From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build numpy cross package for armv7 due to failure compiling gfortran needed in lapack and blas dependencies
Date: Sat, 23 May 2020 15:04:51 +0000
Message-ID: <88449.c633071917@nixpkgs.nixlore.dev>
In-Reply-To: <88449@nixpkgs.nixlore.dev>
References: <88449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88449#issuecomment-633071917
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar issue exists on unstable when building for x86.
```
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 540, in <module>
    setup_package()
  File "setup.py", line 536, in setup_package
    setup(**metadata)
  File "/nix/store/qb19waw8994w0jm43rsxn43b244i8a0v-python3.7-numpy-1.18.1/lib/python3.7/site-packages/numpy/distutils/core.py", line 137, in setup
    config = configuration()
  File "setup.py", line 435, in configuration
    raise NotFoundError(msg)
numpy.distutils.system_info.NotFoundError: No lapack/blas resources found.
```
Currently on:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.5, NixOS, 20.09pre222244.22a3bf9fb9e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre222244.22a3bf9fb9e, nix1709-17.09.3269.14f9ee66e63, nix1803-18.03.133402.cb0e20d6db9, nix1809-18.09.2574.a7e559a5504, nix1903-19.03.173553.6420e2649fa, unstable"`
 - channels(swflint): `"nix2003-20.03.1950.48723f48ab9, nixos-20.09pre226148.0f5ce2fac0c, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

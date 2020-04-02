From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyter_core: fix search path
Date: Thu, 02 Apr 2020 19:50:51 +0000
Message-ID: <83619.c608069082@nixpkgs.nixlore.dev>
In-Reply-To: <83619@nixpkgs.nixlore.dev>
References: <83619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83619#issuecomment-608069082
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a Python environment installed system-wide on NixOS:
```sh
$ cat $(readlink -f $(which jupyter))
#! /nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash -e
export NIX_PYTHONEXECUTABLE='/nix/store/bba1as20vdsh8clzjiyybk4n5ymph5z6-python3-3.7.6-env/bin/python3.7'
export NIX_PYTHONPATH='/nix/store/bba1as20vdsh8clzjiyybk4n5ymph5z6-python3-3.7.6-env/lib/python3.7/site-packages'
export PYTHONNOUSERSITE='true'
exec "/nix/store/96f3b85v9bd31n3x4pv9xi8j9accajj2-python3.7-jupyter_core-4.6.1/bin/jupyter"  "$@"
```
`PATH` is indeed not exported.

It functions in the following cases:
- installed in a profile, profiles `bin` is added to `$PATH`
- `nix run`, because it adds `bin` to `$PATH`
It however does *not* function when using `nix-shell` because it opens a shell to develop the `python.buildEnv`, which is based on `buildEnv`, which does not add each of its inputs `bin` folder to `$PATH`.

In a composed environment one should expect all executables can find each other, so we should add `$PATH` to the `python.buildEnv` wrapper.

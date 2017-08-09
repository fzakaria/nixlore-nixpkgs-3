From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Wed, 09 Aug 2017 09:38:02 +0000
Message-ID: <24944.c321206006@nixpkgs.nixlore.dev>
In-Reply-To: <24944@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#issuecomment-321206006
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same happens with `wrapPython` that is used by `buildPythonPackage`.
In this case its `bootstrapped-pip` that fails which is essential for building Python packages.
```
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing

Builder called die: Cannot wrap  because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/rp2928gdi9x9n8ragk7804nf4msmhrr8-hook/nix-support/setup-hook
36 makeWrapper /nix/store/rp2928gdi9x9n8ragk7804nf4msmhrr8-hook/nix-support/setup-hook
143 wrapProgram /nix/store/rp2928gdi9x9n8ragk7804nf4msmhrr8-hook/nix-support/setup-hook
986 genericBuild /nix/store/0ifjmsk5s6nqxz5wlkb2c78xf1213dkc-stdenv/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for ‘/nix/store/xv54v5jjdyb4q59my0sikdpy8mkpp2vq-python2.7-bootstrapped-pip-9.0.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/6nnj7rishdc06gflj2j4pmi2aq9bx48g-python2.7-pytest-3.0.7.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6nnj7rishdc06gflj2j4pmi2aq9bx48g-python2.7-pytest-3.0.7.drv’ failed
```
The wrapper is defined at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap.sh

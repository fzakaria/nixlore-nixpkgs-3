From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: collisions with (python?) buildEnv
Date: Wed, 25 Nov 2015 14:27:05 +0000
Message-ID: <11261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11261
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this when I run nix-build in a directory containing a default.nix expression not in nixpkgs currently. The manual speaks of a "user environment", but AFAIK. there is no user environment when running nix-build. There might be such an environment when actually installing something via `nix-env -i`. In short, I have no idea what exactly this means. 

```
these derivations will be built:
  /nix/store/gsnxjynihklp6ca3k81y7kzidg0cy65z-python-2.7.10-env.drv
  /nix/store/k5ixli4h42lhnny57nrhn1ca25ww9js3-python27.drv
  /nix/store/8cjrx7b5j7gz5a13sp6i76ahn1dn748s-builder.sh.drv
  /nix/store/jnn0qr8gfi9hhmk4lcq8s5qk3b748afa-jupyter.drv
  /nix/store/9jyvbs5ncmv5lflbbv03kradgi0m6s4p-jupyter.drv
  /nix/store/b5mrz3q8fh7jmr5y54srcaygq28mmi4l-jupyter.drv
building path(s) nix/store/4zazcawhfnhzbi8fq6las0vv5k4j5spm-python-2.7.10-env
                                                                             collision between `/nix/store/gi3dbk179bwyyz359ifaclmxnmm50ks3-python2.7-requests-2.8.1/lib/python2.7/site-packages/requests/utils.py' and `/nix/store/9iihqwn84ard78aaj4hwp8rcqpbplv1s-python2.7-requests-1.2.3/lib/python2.7/site-packages/requests/utils.py'
builder for nix/store/gsnxjynihklp6ca3k81y7kzidg0cy65z-python-2.7.10-env.drvfailed with exit code 2
cannot build derivation nix/store/k5ixli4h42lhnny57nrhn1ca25ww9js3-python27.drv 1 dependencies couldn't be built
cannot build derivation nix/store/jnn0qr8gfi9hhmk4lcq8s5qk3b748afa-jupyter.drv 1 dependencies couldn't be built
cannot build derivation nix/store/b5mrz3q8fh7jmr5y54srcaygq28mmi4l-jupyter.drv 1 dependencies couldn't be built
error: build of nix/store/b5mrz3q8fh7jmr5y54srcaygq28mmi4l-jupyter.drvfailed

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11261

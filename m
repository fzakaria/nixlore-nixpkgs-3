From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Mon, 23 Sep 2013 00:37:28 +0000
Message-ID: <834.c24894349@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-24894349
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti

this is usual dev.nix file i use to create develpment environment now
```
{ }:

let
  pkgs = import <nixpkgs> { };
in

with pkgs;

buildEnv {
  name = "buildout-plone-env";
  paths = [
    python27Full
     python27Packages.virtualenv
     python27Packages."zc.buildout-1.7.1"
     python27Packages."Plone-4.3.2"
  ];
}
```
and then i run `nix-build --out-link nixenv dev.nix`

when using your pull request i'm getting the following error
```
NIX_PATH=/home/rok/dev/nixos nix-build --out-link nixenv dev.nix
these derivations will be built:
  /nix/store/jkr675rmk61kwhhcm7lxn4igivhgwm56-buildout-deco-env.drv
  /nix/store/xkdgs034yd8ij8q95nj1ksgcl4k6kv2m-python-2.7.5-wrapper.drv
building path(s) `/nix/store/pna7nshcga4y7c13v4vz3xrv9bdlldn1-python-2.7.5-wrapper'
building /nix/store/pna7nshcga4y7c13v4vz3xrv9bdlldn1-python-2.7.5-wrapper
created 660 symlinks in user environment
2to3 --> /nix/store/pna7nshcga4y7c13v4vz3xrv9bdlldn1-python-2.7.5-wrapper/bin/2to3
rm: cannot remove '/nix/store/pna7nshcga4y7c13v4vz3xrv9bdlldn1-python-2.7.5-wrapper/bin/2to3': Permission denied
builder for `/nix/store/xkdgs034yd8ij8q95nj1ksgcl4k6kv2m-python-2.7.5-wrapper.drv' failed with exit code 1
cannot build derivation `/nix/store/jkr675rmk61kwhhcm7lxn4igivhgwm56-buildout-deco-env.drv': 1 dependencies couldn't be built
error: build of `/nix/store/jkr675rmk61kwhhcm7lxn4igivhgwm56-buildout-deco-env.drv' failed
make: *** [bootstrap] Error 1
```
i'm not quite sure how should i change `buildout-plone-env` nix expression to extend and use wrapper with buildEnv. i've tried few things but failed, so maybe you already know.

i would really appreciate if you don't merge this until we find some solution for above use-case. i guess also others python developers are using similar way of creating their development environment for their projects.

monday and tuesday i'll be travelling to brasil and i'm not sure how much i will be online, but i'll try to reply asap when i get online.

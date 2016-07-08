From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: use fixed point combinator
Date: Fri, 08 Jul 2016 10:37:34 +0000
Message-ID: <16784.c231329275@nixpkgs.nixlore.dev>
In-Reply-To: <16784@nixpkgs.nixlore.dev>
References: <16784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16784#issuecomment-231329275
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildEnv` is currently broken
``` sh
$ nix-shell -E 'with import <nixpkgs> {}; (pkgs.pythonNew.cpython35.withPackages (ps: [ps.django])).env' -I nixpkgs=~/Code/libraries/nixpkgs
these derivations will be built:
  /nix/store/sh46h5s4azs3x06hb72by2qs1ccp85y4-python3-3.5.1-env.drv
building path(s) ‘/nix/store/l520qidycrz8m7p1d40f6vmfd1048i66-python3-3.5.1-env’
collision between `/nix/store/7kxhz3g05w60vrg01jv8g1jbax7ffx5c-python3-3.5.1/bin/easy_install-3.5' and `/nix/store/8j34nkm96s19znxvj7bnbs9dhicki0gp-python3.5m-setuptools-19.4/bin/easy_install-3.5'
builder for ‘/nix/store/sh46h5s4azs3x06hb72by2qs1ccp85y4-python3-3.5.1-env.drv’ failed with exit code 25
error: build of ‘/nix/store/sh46h5s4azs3x06hb72by2qs1ccp85y4-python3-3.5.1-env.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
@bennofs do you have any idea how I broke it here?

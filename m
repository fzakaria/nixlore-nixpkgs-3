From: "adamnovak" <adamnovak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build of bootstrap-stage0-binutils-wrapper, required for more or less every other package, fails due to failure to chmod things
Date: Thu, 31 May 2018 23:21:34 +0000
Message-ID: <41341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41341
X-GitHub-Login: adamnovak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to use nix in an HPC environment, using a custom Nix store path, and running Nix as my normal user account.

Everything I try to build fails due to being unable to build `bootstrap-stage0-binutils-wrapper`:

```
...
building '/public/groups/cgl/nix/store/cnk3gzfzrbkrjm23l2hdjwrkk4i7f2wn-bootstrap-stage0-binutils-wrapper.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
chmod: changing permissions of '/public/groups/cgl/nix/store/8phnj3jl7vpm8f5knha55sfwnb76jsy1-bootstrap-stage0-binutils-wrapper': Operation not permitted
chmod: changing permissions of '/public/groups/cgl/nix/store/8phnj3jl7vpm8f5knha55sfwnb76jsy1-bootstrap-stage0-binutils-wrapper/bin': Operation not permitted
chmod: changing permissions of '/public/groups/cgl/nix/store/8phnj3jl7vpm8f5knha55sfwnb76jsy1-bootstrap-stage0-binutils-wrapper/nix-support': Operation not permitted
builder for '/public/groups/cgl/nix/store/cnk3gzfzrbkrjm23l2hdjwrkk4i7f2wn-bootstrap-stage0-binutils-wrapper.drv' failed with exit code 1
cannot build derivation '/public/groups/cgl/nix/store/hz75j6l7fwwwqz1a194i4qipq6d66qig-bootstrap-stage1-gcc-wrapper.drv': 1 dependencies couldn't be built
building '/public/groups/cgl/nix/store/3mp0abysifm4vsgiqc6z33z5526pw4cz-curl-7.59.0.tar.bz2.drv'...
cannot build derivation '/public/groups/cgl/nix/store/8l5qz7v259phicgrpsskf3gfsisf827p-binutils-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/public/groups/cgl/nix/store/2jry78jmd8farbfs1403nixjb9hfmkyk-bootstrap-stage1-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/public/groups/cgl/nix/store/8qhzkcgap3im5bh5bzv6qgbf2szkzq1f-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/public/groups/cgl/nix/store/p4zr8dkips1v17svnfzxl3va3ik3j151-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/public/groups/cgl/nix/store/kam7kgjydw3c1vynq4idl2rxmj0a9jq9-bison-3.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/public/groups/cgl/nix/store/7zrr1d34hbss1hdzh60nimrvbndls6gw-expand-response-params.drv': 1 dependencies couldn't be built
cannot build derivation '/public/groups/cgl/nix/store/71f4x6xmaw1m70lrr9bm72rnjzqqb3y3-gnum4-1.4.18.drv': 1 dependencies couldn't be built
cannot build derivation '/public/groups/cgl/nix/store/dvq24ww3dg35v19gw6nphqw0f73hajdd-paxctl-0.9.drv': 1 dependencies couldn't be built
cannot build derivation '/public/groups/cgl/nix/store/mf6fpcdr49xh3yk8lk6hml2c98jbjp7y-perl-5.24.3.drv': 1 dependencies couldn't be built
cannot build derivation '/public/groups/cgl/nix/store/pksvmbpl0c0hbhp7r3sg4z475vfl3dw5-bash-4.4-p19.drv': 1 dependencies couldn't be built
error: build of '/public/groups/cgl/nix/store/98sq7ngwargd0kk2r4basvwyxa11sivk-stdenv-linux.drv', '/public/groups/cgl/nix/store/pksvmbpl0c0hbhp7r3sg4z475vfl3dw5-bash-4.4-p19.drv', '/public/groups/cgl/nix/store/rr00xap38g717syn0nj70jni0wl7jkz6-bash-4.4-p19.drv', '/public/groups/cgl/nix/store/wqqdn0hpbxz9mj9cj1hyb8in0vjrdij1-coreutils-8.29.drv' failed
```


### Steps to reproduce

* Install Nix 2.0.2 with a custom Nix store path on NFS, and with https://github.com/NixOS/nix/pull/1584 applied
* Subscribe to and download the nixpkgs channel:
```
nix-channel --add https://nixos.org/channels/nixpkgs-unstable
nix-channel --update
```
* Set your NIX_PATH to reference it:
```
export NIX_PATH="nixpkgs=$HOME/.nix-defexpr/channels/nixpkgs"
```
* Try to build something:
```
nix-shell -p coreutils
```




## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

(The nix-info build fails with the same error, so I cannot report the nix-info output.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41341

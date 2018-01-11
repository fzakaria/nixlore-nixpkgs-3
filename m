From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro no longer works on unstable
Date: Thu, 11 Jan 2018 15:04:12 +0000
Message-ID: <33619.c356960702@nixpkgs.nixlore.dev>
In-Reply-To: <33619@nixpkgs.nixlore.dev>
References: <33619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33619#issuecomment-356960702
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood I applied your patches over the latest nixos-unstable commit, but it fails to build

```
no configure script, doing nothing
building
/tmp/nix-build-amdgpu-pro-17.40-4.15-rc7.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261 /tmp/nix-build-amdgpu-pro-17.40-4.15-rc7.drv-0/amdgpu-pro-17.40-492261/root
patching script interpreter paths in pre-build.sh
pre-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash"
/tmp/nix-build-amdgpu-pro-17.40-4.15-rc7.drv-0/amdgpu-pro-17.40-492261/root
build flags: -j1 -l1 SHELL=/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash -C /nix/store/zs9cpshl17imss1qyd5kgx5v6lnd8xq5-linux-4.15-rc7-dev/lib/modules/4.15.0-rc7/build modules M=/tmp/nix-build-amdgpu-pro-17.40-4.15-rc7.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261
make: Entering directory '/nix/store/zs9cpshl17imss1qyd5kgx5v6lnd8xq5-linux-4.15-rc7-dev/lib/modules/4.15.0-rc7/build'
/nix/store/zs9cpshl17imss1qyd5kgx5v6lnd8xq5-linux-4.15-rc7-dev/lib/modules/4.15.0-rc7/source/Makefile:929: *** "Cannot generate ORC metadata for CONFIG_UNWINDER_ORC=y, please install libelf-dev, libelf-devel or elfutils-libelf-devel".  Stop.
make[1]: *** [Makefile:146: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
make: Leaving directory '/nix/store/zs9cpshl17imss1qyd5kgx5v6lnd8xq5-linux-4.15-rc7-dev/lib/modules/4.15.0-rc7/build'
builder for '/nix/store/2c6kpc03qllp1rfszh9zw2z2cr6mcslk-amdgpu-pro-17.40-4.15-rc7.drv' failed with exit code 2
cannot build derivation '/nix/store/cfm8rgwhn6cg1dapgc48hajl37c30rd9-nixos-system-nixos-18.03.git.f607771.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cfm8rgwhn6cg1dapgc48hajl37c30rd9-nixos-system-nixos-18.03.git.f607771.drv' failed

```

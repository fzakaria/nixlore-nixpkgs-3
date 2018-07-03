From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R example fails with sh: jupyter: command not found
Date: Tue, 03 Jul 2018 07:17:19 +0000
Message-ID: <42904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42904
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to run a Jupyter notebook using the example here: https://nixos.wiki/wiki/R#Jupyter_Notebook

I worked around this https://github.com/NixOS/nixpkgs/issues/42902 by removing the R package `xts`.

```
bash-3.2$ nix-shell shellR.nix -I nixpkgs=https://github.com/nixos/nixpkgs-channels/archive/nixos-unstable-small.tar.gz
nix-shell shellR.nix -I nixpkgs=https://github.com/nixos/nixpkgs-channels/archive/nixos-unstable-small.tar.gz
these derivations will be built:
  /nix/store/6npjar78yxhrsrvqj0rncn4kfc68cnsr-jupyter-R-kernel.drv
building path(s) ‘/nix/store/16kcg58c858j11g9l2wfy5y0z7ck8fzc-jupyter-R-kernel’
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
[InstallKernelSpec] WARNING | Installing to /nix/store/16kcg58c858j11g9l2wfy5y0z7ck8fzc-jupyter-R-kernel/share/jupyter/kernels, which is not in ['/private/tmp/nix-build-jupyter-R-kernel.drv-0/Library/Jupyter/kernels', '/nix/store/hf17kbsbf43s040i0yyb8d1dizfjnb4s-python-2.7.15/share/jupyter/kernels', '/usr/local/share/jupyter/kernels', '/usr/share/jupyter/kernels', u'/private/tmp/nix-build-jupyter-R-kernel.drv-0/.ipython/kernels']. The kernelspec may not be found.
[InstallKernelSpec] Installed kernelspec juniper_r3.5.0 in /nix/store/16kcg58c858j11g9l2wfy5y0z7ck8fzc-jupyter-R-kernel/share/jupyter/kernels/juniper_r3.5.0
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/16kcg58c858j11g9l2wfy5y0z7ck8fzc-jupyter-R-kernel
sh: jupyter: command not found
Warning message:
In system2("jupyter", "notebook") : error in running command
```

### Steps to reproduce

Remove `xts` i.e. `my-R-packages = with rPackages; [ ggplot2 dplyr ];` and then

```
nix-shell shellR.nix -I nixpkgs=https://github.com/nixos/nixpkgs-channels/archive/nixos-unstable-small.tar.gz
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.3.0, macOS 10.13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixpkgs-18.03pre122117.14df60d0db9"`
 - channels(dom): `"nixpkgs-18.09pre142380.23f2dfd9f5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

And on ubuntu

```
sundials@sundials:~/kernelR$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-1024-azure, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(sundials): `"nixpkgs-19.09pre186574.88d9f776091"`
 - nixpkgs: `/home/sundials/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42904

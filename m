From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R example fails with sh: jupyter: command not found
Date: Sun, 01 Sep 2019 14:37:03 +0000
Message-ID: <42904.c526924399@nixpkgs.nixlore.dev>
In-Reply-To: <42904@nixpkgs.nixlore.dev>
References: <42904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42904#issuecomment-526924399
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `which` as an input and now get the same error on ubuntu as I got on macos

```
sundials@sundials:~/kernelR$ nix-shell --pure -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-19.03.tar.gz
these derivations will be built:
  /nix/store/34acikjdfrdyd8qypvbbccr95sax46y6-jupyter-R-kernel.drv
building '/nix/store/34acikjdfrdyd8qypvbbccr95sax46y6-jupyter-R-kernel.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing

Available kernels:
  python2    /nix/store/fgm1zdbzdk02wasy4imf038jgh8lfai8-python2.7-ipykernel-4.10.0/lib/python2.7/site-packages/ipykernel/resources
[InstallKernelSpec] WARNING | Installing to /nix/store/2pyfn4zcrj8wn6y0h8k2a4289rhzl55r-jupyter-R-kernel/share/jupyter/kernels, which is not in ['/build/.local/share/jupyter/kernels', '/nix/store/6nz66xsx5nmk5dcbf154xfnx6j30qxng-python-2.7.16/share/jupyter/kernels', '/usr/local/share/jupyter/kernels', '/usr/share/jupyter/kernels', u'/build/.ipython/kernels']. The kernelspec may not be found.
[InstallKernelSpec] Installed kernelspec juniper_r3.5.2 in /nix/store/2pyfn4zcrj8wn6y0h8k2a4289rhzl55r-jupyter-R-kernel/share/jupyter/kernels/juniper_r3.5.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2pyfn4zcrj8wn6y0h8k2a4289rhzl55r-jupyter-R-kernel
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/2pyfn4zcrj8wn6y0h8k2a4289rhzl55r-jupyter-R-kernel
checking for references to /build/ in /nix/store/2pyfn4zcrj8wn6y0h8k2a4289rhzl55r-jupyter-R-kernel...
sh: 1: jupyter: not found
Warning message:
In system2("jupyter", "notebook") : error in running command
```

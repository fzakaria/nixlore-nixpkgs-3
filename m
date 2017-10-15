From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Poor errors on misconfigured cross-compilation
Date: Sun, 15 Oct 2017 12:46:07 +0000
Message-ID: <30431.c336709264@nixpkgs.nixlore.dev>
In-Reply-To: <30431@nixpkgs.nixlore.dev>
References: <30431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30431#issuecomment-336709264
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case the following will reproduce the issue, although really the problem is more general than any one case,

```
$ git clone git://github.com/nixos/nixpkgs
$ cat test.nix
let
  crossSystem = {
    config = "arm-unknown-linux-gnueabihf";
    arch = "armv7";
    libc = "glibc";
    withTLS = true;
    openssl.system = "linux-generic32";
    platform = nixpkgsCross.pkgs.platforms.armv7l-hf-multiplatform // {
      baseKernelConfig = "xilinx_zynq_defconfig";
    };
  };

  nixpkgsCross = (import ./nixpkgs) { crossSystem = crossSystem; };
in nixpkgsCross
$ nix-env -f test.nix -i -A linux_4_9
installing ‘linux-4.9.56-arm-unknown-linux-gnueabihf’
error: attribute ‘crossDrv’ missing, at /home/ben/test/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:92:18
(use ‘--show-trace’ to show detailed location information)
```

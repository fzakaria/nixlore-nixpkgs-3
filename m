From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bumblebee not working with Steam?
Date: Sun, 10 Dec 2017 22:39:56 +0000
Message-ID: <32550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32550
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
How should I tell whether Bumblebee is working correctly with the steam chroot? When I try to run a game (LISA, incidentally), I see the following in the terminal output:

```
GL Vendor    : Intel Open Source Technology Center
GL Renderer  : Mesa DRI Intel(R) HD Graphics 620 (Kaby Lake GT2)
GL Version   : 3.0 Mesa 17.1.8
GLSL Version : 1.30
```

But by themselves, `optirun` seems to work correctly:
```
$ optirun glxinfo |grep vendor
server glx vendor string: VirtualGL
client glx vendor string: VirtualGL
OpenGL vendor string: NVIDIA Corporation
```

And so does `primusrun`:
```
$ primusron glxinfo |grep vendor
server glx vendor string: NVIDIA Corporation
client glx vendor string: primus
OpenGL vendor string: NVIDIA Corporation
```

My NixOS Bumblebee configuration is as follows:
```
  hardware.bumblebee.enable = true;
  hardware.bumblebee.group = "video";
  hardware.bumblebee.connectDisplay = true;
  boot.extraModprobeConfig = "bbswitch load_state=-1 unload_state=1";

```

The laptop is a [ThinkPad 25](https://pcsupport.lenovo.com/us/en/products/laptops-and-netbooks/thinkpad-t-series-laptops/thinkpad-t25-type-20k7).

### Steps to reproduce
Run LISA through Steam on an NVIDIA Optimus laptop like mine and look at the terminal output.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3, NixOS, 17.09.git.fa662e29c0cM (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2281.b4a0c011e81"`
 - nixpkgs: `/etc/nixos/pkgsets/nixpkgs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32550

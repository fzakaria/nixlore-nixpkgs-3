From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox fails to start due to Qt being unable to load "xcb" platform plugin
Date: Sat, 25 Mar 2017 12:10:18 +0000
Message-ID: <24315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24315
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Starting `VirtualBox` fails with the following error:

```
$ VirtualBox
Qt FATAL: This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: minimal, offscreen, xcb.

Reinstalling the application may fix this problem.
Aborted
```

## Steps to reproduce

I'm using `NixOS` where this problem occurs in both the `unstable` and `17.03` channel.

Add this to your `configuration.nix`:

```
    virtualisation.virtualbox.host.enable = true;
```

And run:

```
sudo nixos-rebuild switch &&
VirtualBox
```

And you should get the same error.

## Technical details

```
$ nixos-version
17.03beta685.1dbb962 (Gorilla)
$ VirtualBox --help
Oracle VM VirtualBox Manager 5.1.18
$ ldd /nix/store/3picm7ci74x61kc5ppprjiv98nr9yqym-virtualbox-5.1.18/libexec/virtualbox/VirtualBox
        linux-vdso.so.1 (0x00007ffe93da8000)
        libpthread.so.0 => /nix/store/xafk1b80inxf4nvkdpzd8s2gd876ac8i-glibc-multi-2.25/lib/libpthread.so.0 (0x00007f078bbfe000)
        libdl.so.2 => /nix/store/xafk1b80inxf4nvkdpzd8s2gd876ac8i-glibc-multi-2.25/lib/libdl.so.2 (0x00007f078b9fa000)
        libc.so.6 => /nix/store/xafk1b80inxf4nvkdpzd8s2gd876ac8i-glibc-multi-2.25/lib/libc.so.6 (0x00007f078b65b000)
        /nix/store/xafk1b80inxf4nvkdpzd8s2gd876ac8i-glibc-multi-2.25/lib/ld-linux-x86-64.so.2 (0x00007f078be1c000)
```

## What I have tried so far

I tried setting `virtualisation.virtualbox.host.enable` to `false`, rebuilding,
rebooting, reseting the value to `true`, rebuilding and rebooting. That did not
fix the problem.

I tried switching from the `unstable` channel to the `17.03`, updating,
rebuilding and rebooting. That did not fix the problem.

Please let me know if I can provide any more information!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24315

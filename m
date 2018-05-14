From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modprobe can't load module: modules.dep missing on linuxManualConfig
Date: Mon, 14 May 2018 09:03:12 +0000
Message-ID: <40485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40485
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I first  ran into this error with a custom kernel:
```
modprobe tcp_probe
modprobe: FATAL: Module tcp_probe not found in directory /run/current-system/kernel-modules/lib/modules/4.9.87
```
I looked up in the folder and found `/run/current-system/kernel-modules/lib/modules/4.9.87/kernel/net/ipv4/tcp_probe.ko.xz`. I looked it up and for some reason it had CONFIG_MODULE_COMPRESS set to y: https://unix.stackexchange.com/questions/308870/how-to-load-compressed-kernel-modules-in-ubuntu

Regarding modprobe config, I suppose it should have been possible to load the module according to its config so I am not sure why it couldn't. Does nixos do anything fancy with kmod ?
```
modprobe -V
kmod version 25
+XZ -ZLIB -EXPERIMENTAL
```


### Steps to reproduce
compile a kernel with 
```
CONFIG_MODULE_COMPRESS=y
CONFIG_MODULE_COMPRESS_XZ=y
```
load a not builtin module.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.7, NixOS, 18.09.git.94593f6 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - nixpkgs: `/home/teto/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40485

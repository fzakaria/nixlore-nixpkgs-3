From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: kernel: Add kernels with rt patchset
Date: Sun, 19 May 2019 20:21:59 +0000
Message-ID: <59268.c493788468@nixpkgs.nixlore.dev>
In-Reply-To: <59268@nixpkgs.nixlore.dev>
References: <59268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59268#issuecomment-493788468
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build this on the latest unstable, by putting
```
  boot.kernelPackages = pkgs.linux_rt;
```
in my config.

I get:
```
building Nix...
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at /home/bart/source/nixpkgs/nixos/modules/system/activation/top-level.nix:274:5:
while evaluating 'foldr' at /home/bart/source/nixpkgs/lib/lists.nix:39:20, called from /home/bart/source/nixpkgs/nixos/modules/system/activation/top-level.nix:138:12:
while evaluating 'fold'' at /home/bart/source/nixpkgs/lib/lists.nix:42:15, called from /home/bart/source/nixpkgs/lib/lists.nix:46:8:
while evaluating the attribute 'assertions' at undefined position:
while evaluating anonymous function at /home/bart/source/nixpkgs/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/bart/source/nixpkgs/lib/modules.nix:338:9:
while evaluating the option `assertions':
while evaluating the attribute 'isDefined' at /home/bart/source/nixpkgs/lib/modules.nix:375:5:
while evaluating the attribute 'values' at /home/bart/source/nixpkgs/lib/modules.nix:364:9:
while evaluating the attribute 'values' at /home/bart/source/nixpkgs/lib/modules.nix:458:7:
while evaluating anonymous function at /home/bart/source/nixpkgs/lib/modules.nix:350:28, called from /home/bart/source/nixpkgs/lib/modules.nix:350:17:
while evaluating 'dischargeProperties' at /home/bart/source/nixpkgs/lib/modules.nix:417:25, called from /home/bart/source/nixpkgs/lib/modules.nix:351:62:
while evaluating 'dischargeProperties' at /home/bart/source/nixpkgs/lib/modules.nix:417:25, called from /home/bart/source/nixpkgs/lib/modules.nix:423:11:
while evaluating the attribute 'content' at /home/bart/source/nixpkgs/lib/modules.nix:502:14:
while evaluating the attribute 'boot.kernelPackages.kernel' at undefined position:
while evaluating anonymous function at /home/bart/source/nixpkgs/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/bart/source/nixpkgs/lib/modules.nix:338:9:
while evaluating the option `boot.kernelPackages':
while evaluating 'apply' at /home/bart/source/nixpkgs/nixos/modules/system/boot/kernel.nix:39:15, called from /home/bart/source/nixpkgs/lib/modules.nix:333:11:
attribute 'extend' missing, at /home/bart/source/nixpkgs/nixos/modules/system/boot/kernel.nix:39:31
```

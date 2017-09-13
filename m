From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] kernelmptcp: 0.91.3 -> 0.92.1
Date: Wed, 13 Sep 2017 03:00:29 +0000
Message-ID: <29226.c329044047@nixpkgs.nixlore.dev>
In-Reply-To: <29226@nixpkgs.nixlore.dev>
References: <29226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29226#issuecomment-329044047
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: setting   `boot.kernelPackages = pkgs.linuxPackages_mptcp;` seems to solve the 2nd problem, now compiling


That improved the situation quite a bit, i.e., it now compiles
```
checking for references to /tmp/nix-build-linux-4.4.83-mptcp_v0.92.1.drv-0 in /nix/store/hiipbya20i6fmk2811vs9w6k5vn74pav-linux-4.4.83-mptcp_v0.92.1-dev...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
cannot find section .dynamic
```
as it doesn't sound too dramatic, I tried booting it via  `boot.kernelPackages = pkgs.linux_mptcp;` in my configuration.nix but it ends with `attribute ‘extend’ missing, at /home/teto/nixpkgs/nixos/modules/system/boot/kernel.nix:26:31`; full trace

```

sudo LANG=C nixos-rebuild switch --show-trace                ~/nixpkgsbis
building Nix...
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:252:5:
while evaluating ‘foldr’ at /home/teto/nixpkgs/lib/lists.nix:34:20, called from /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:132:12:
while evaluating ‘fold'’ at /home/teto/nixpkgs/lib/lists.nix:37:15, called from /home/teto/nixpkgs/lib/lists.nix:41:8:
while evaluating ‘showWarnings’ at /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:98:18, called from /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:105:16:
while evaluating ‘foldr’ at /home/teto/nixpkgs/lib/lists.nix:34:20, called from /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:98:23:
while evaluating ‘fold'’ at /home/teto/nixpkgs/lib/lists.nix:37:15, called from /home/teto/nixpkgs/lib/lists.nix:41:8:
while evaluating the attribute ‘warnings’ at /home/teto/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:73:45, called from /home/teto/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /home/teto/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `warnings':
while evaluating the attribute ‘isDefined’ at /home/teto/nixpkgs/lib/modules.nix:342:5:
while evaluating ‘filterOverrides’ at /home/teto/nixpkgs/lib/modules.nix:417:21, called from /home/teto/nixpkgs/lib/modules.nix:326:18:
while evaluating ‘concatMap’ at /home/teto/nixpkgs/lib/lists.nix:102:18, called from /home/teto/nixpkgs/lib/modules.nix:423:8:
while evaluating ‘concatMap’ at /home/teto/nixpkgs/lib/lists.nix:102:18, called from /home/teto/nixpkgs/lib/modules.nix:321:17:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:321:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /home/teto/nixpkgs/lib/modules.nix:384:25, called from /home/teto/nixpkgs/lib/modules.nix:322:62:
while evaluating the attribute ‘value’ at /home/teto/nixpkgs/lib/modules.nix:214:48:
while evaluating the attribute ‘config.warnings’ at /home/teto/nixpkgs/nixos/modules/system/boot/systemd.nix:714:5:
while evaluating ‘mapAttrsToList’ at /home/teto/nixpkgs/lib/attrsets.nix:223:23, called from /home/teto/nixpkgs/nixos/modules/system/boot/systemd.nix:714:29:
while evaluating the attribute ‘services’ at /home/teto/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:73:45, called from /home/teto/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /home/teto/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `systemd.services':
while evaluating the attribute ‘isDefined’ at /home/teto/nixpkgs/lib/modules.nix:342:5:
while evaluating ‘filterOverrides’ at /home/teto/nixpkgs/lib/modules.nix:417:21, called from /home/teto/nixpkgs/lib/modules.nix:326:18:
while evaluating ‘concatMap’ at /home/teto/nixpkgs/lib/lists.nix:102:18, called from /home/teto/nixpkgs/lib/modules.nix:423:8:
while evaluating ‘concatMap’ at /home/teto/nixpkgs/lib/lists.nix:102:18, called from /home/teto/nixpkgs/lib/modules.nix:321:17:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:321:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /home/teto/nixpkgs/lib/modules.nix:384:25, called from /home/teto/nixpkgs/lib/modules.nix:322:62:
while evaluating the attribute ‘condition’ at /home/teto/nixpkgs/lib/modules.nix:465:14:
while evaluating the attribute ‘condition’ at /home/teto/nixpkgs/lib/modules.nix:465:14:
while evaluating the attribute ‘condition’ at /home/teto/nixpkgs/lib/modules.nix:465:14:
while evaluating the attribute ‘services.klogd.enable’ at /home/teto/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:73:45, called from /home/teto/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /home/teto/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `services.klogd.enable':
while evaluating the attribute ‘isDefined’ at /home/teto/nixpkgs/lib/modules.nix:342:5:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:331:19, called from /home/teto/nixpkgs/lib/modules.nix:331:14:
while evaluating the attribute ‘value._type’ at /home/teto/nixpkgs/lib/modules.nix:422:73:
while evaluating the attribute ‘value.content’ at /home/teto/nixpkgs/lib/modules.nix:480:14:
while evaluating the attribute ‘default’ at /home/teto/nixpkgs/nixos/modules/services/logging/klogd.nix:12:7:
while evaluating ‘versionOlder’ at /home/teto/nixpkgs/lib/strings.nix:351:22, called from /home/teto/nixpkgs/nixos/modules/services/logging/klogd.nix:12:17:
while evaluating ‘getVersion’ at /home/teto/nixpkgs/lib/strings.nix:375:16, called from /home/teto/nixpkgs/nixos/modules/services/logging/klogd.nix:12:31:
while evaluating the attribute ‘boot.kernelPackages.kernel’ at /home/teto/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:73:45, called from /home/teto/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /home/teto/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `boot.kernelPackages':
while evaluating ‘apply’ at /home/teto/nixpkgs/nixos/modules/system/boot/kernel.nix:26:15, called from /home/teto/nixpkgs/lib/modules.nix:305:11:
attribute ‘extend’ missing, at /home/teto/nixpkgs/nixos/modules/system/boot/kernel.nix:26:31
```

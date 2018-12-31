From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 31 Dec 2018 01:32:44 +0000
Message-ID: <52767.c450599760@nixpkgs.nixlore.dev>
In-Reply-To: <52767@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#issuecomment-450599760
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get a release notes update? My neovim plugins are all broken now with the following error, which I'm fine with breaking changes, but lets make sure we have a note in the release notes:

```
building Nix...
building the system configuration...
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-sarov-19.03.git.2f218c64ea9' at /home/sam/nixpkgs/custom/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating the attribute 'system.activationScripts.script' at /home/sam/nixpkgs/custom/nixos/modules/system/activation/activation-script.nix:68:9:
while evaluating 'textClosureMap' at /home/sam/nixpkgs/custom/lib/strings-with-deps.nix:70:35, called from /home/sam/nixpkgs/custom/nixos/modules/system/activation/activation-script.nix:89:18:
while evaluating 'id' at /home/sam/nixpkgs/custom/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at /home/sam/nixpkgs/custom/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at /home/sam/nixpkgs/custom/lib/strings-with-deps.nix:77:38:
while evaluating the attribute 'sources' of the derivation 'etc' at /home/sam/nixpkgs/custom/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating anonymous function at /home/sam/nixpkgs/custom/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/sam/nixpkgs/custom/lib/modules.nix:336:9:
while evaluating the option `environment.etc.systemd/system.source':
while evaluating the attribute 'mergedValue' at /home/sam/nixpkgs/custom/lib/modules.nix:369:5:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/modules.nix:369:32, called from /home/sam/nixpkgs/custom/lib/modules.nix:369:19:
while evaluating 'check' at /home/sam/nixpkgs/custom/lib/types.nix:245:15, called from /home/sam/nixpkgs/custom/lib/modules.nix:370:10:
while evaluating the attribute 'buildCommand' of the derivation 'system-units' at /home/sam/nixpkgs/custom/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating the attribute 'text' of the derivation 'unit-dbus.service' at /home/sam/nixpkgs/custom/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating the attribute 'text' at undefined position:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/sam/nixpkgs/custom/lib/modules.nix:336:9:
while evaluating the option `systemd.units.dbus.service.text':
while evaluating the attribute 'isDefined' at /home/sam/nixpkgs/custom/lib/modules.nix:374:5:
while evaluating the attribute 'values' at /home/sam/nixpkgs/custom/lib/modules.nix:362:9:
while evaluating the attribute 'values' at /home/sam/nixpkgs/custom/lib/modules.nix:458:7:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/modules.nix:348:28, called from /home/sam/nixpkgs/custom/lib/modules.nix:348:17:
while evaluating 'dischargeProperties' at /home/sam/nixpkgs/custom/lib/modules.nix:416:25, called from /home/sam/nixpkgs/custom/lib/modules.nix:349:62:
while evaluating the attribute 'value' at /home/sam/nixpkgs/custom/lib/modules.nix:232:58:
while evaluating the attribute 'config.text' at /home/sam/nixpkgs/custom/nixos/modules/system/boot/systemd.nix:315:7:
while evaluating 'commonUnitText' at /home/sam/nixpkgs/custom/nixos/modules/system/boot/systemd.nix:299:20, called from /home/sam/nixpkgs/custom/nixos/modules/system/boot/systemd.nix:315:14:
while evaluating 'attrsToSection' at /home/sam/nixpkgs/custom/nixos/modules/system/boot/systemd-lib.nix:105:20, called from /home/sam/nixpkgs/custom/nixos/modules/system/boot/systemd.nix:301:9:
while evaluating 'mapAttrsToList' at /home/sam/nixpkgs/custom/lib/attrsets.nix:233:23, called from /home/sam/nixpkgs/custom/nixos/modules/system/boot/systemd-lib.nix:106:33:
while evaluating the attribute 'unitConfig' at undefined position:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/sam/nixpkgs/custom/lib/modules.nix:336:9:
while evaluating the option `systemd.services.dbus.unitConfig':
while evaluating the attribute 'mergedValue' at /home/sam/nixpkgs/custom/lib/modules.nix:369:5:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/modules.nix:369:32, called from /home/sam/nixpkgs/custom/lib/modules.nix:369:19:
while evaluating 'merge' at /home/sam/nixpkgs/custom/lib/types.nix:282:20, called from /home/sam/nixpkgs/custom/lib/modules.nix:372:8:
while evaluating 'filterAttrs' at /home/sam/nixpkgs/custom/lib/attrsets.nix:124:23, called from /home/sam/nixpkgs/custom/lib/types.nix:283:35:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/attrsets.nix:125:29, called from /home/sam/nixpkgs/custom/lib/attrsets.nix:125:18:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/types.nix:283:51, called from /home/sam/nixpkgs/custom/lib/attrsets.nix:125:62:
while evaluating the attribute 'X-Restart-Triggers' at /home/sam/nixpkgs/custom/lib/attrsets.nix:344:7:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/types.nix:283:86, called from /home/sam/nixpkgs/custom/lib/attrsets.nix:344:15:
while evaluating the attribute 'optionalValue' at /home/sam/nixpkgs/custom/lib/modules.nix:376:5:
while evaluating the attribute 'values' at /home/sam/nixpkgs/custom/lib/modules.nix:362:9:
while evaluating the attribute 'values' at /home/sam/nixpkgs/custom/lib/modules.nix:458:7:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/modules.nix:348:28, called from /home/sam/nixpkgs/custom/lib/modules.nix:348:17:
while evaluating 'dischargeProperties' at /home/sam/nixpkgs/custom/lib/modules.nix:416:25, called from /home/sam/nixpkgs/custom/lib/modules.nix:349:62:
while evaluating the attribute 'value' at /home/sam/nixpkgs/custom/lib/types.nix:288:55:
while evaluating the attribute 'X-Restart-Triggers' at /home/sam/nixpkgs/custom/nixos/modules/system/boot/systemd.nix:216:13:
while evaluating the attribute 'serviceDirectories' of the derivation 'dbus-1' at /home/sam/nixpkgs/custom/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/types.nix:257:14, called from undefined position:
while evaluating the attribute 'value' at /home/sam/nixpkgs/custom/lib/modules.nix:377:27:
while evaluating anonymous function at /home/sam/nixpkgs/custom/lib/modules.nix:369:32, called from /home/sam/nixpkgs/custom/lib/modules.nix:369:19:
while evaluating 'check' at /home/sam/nixpkgs/custom/lib/types.nix:245:15, called from /home/sam/nixpkgs/custom/lib/modules.nix:370:10:
while evaluating the attribute 'passAsFile' of the derivation 'system-path' at /home/sam/nixpkgs/custom/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating the attribute 'buildCommand' of the derivation 'neovim-0.3.1' at /home/sam/nixpkgs/custom/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating 'optionalString' at /home/sam/nixpkgs/custom/lib/strings.nix:200:5, called from /home/sam/nixpkgs/custom/pkgs/applications/editors/neovim/wrapper.nix:84:9:
while evaluating the attribute 'passAsFile' of the derivation 'python-2.7.15-env' at /home/sam/nixpkgs/custom/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating 'requiredPythonModules' at /home/sam/nixpkgs/custom/pkgs/top-level/python-packages.nix:94:27, called from /home/sam/nixpkgs/custom/pkgs/development/interpreters/python/wrapper.nix:14:13:
while evaluating 'unique' at /home/sam/nixpkgs/custom/lib/lists.nix:630:12, called from /home/sam/nixpkgs/custom/pkgs/top-level/python-packages.nix:96:6:
while evaluating anonymous function at /home/sam/nixpkgs/custom/pkgs/applications/editors/neovim/wrapper.nix:44:50, called from /home/sam/nixpkgs/custom/pkgs/development/interpreters/python/with-packages.nix:3:19:
while evaluating anonymous function at /home/sam/nixpkgs/custom/pkgs/applications/editors/neovim/wrapper.nix:47:24, called from /home/sam/nixpkgs/custom/pkgs/applications/editors/neovim/wrapper.nix:47:13:
while evaluating anonymous function at /home/sam/nixpkgs/custom/pkgs/applications/editors/neovim/wrapper.nix:41:28, called from undefined position:
while evaluating anonymous function at /home/sam/nixpkgs/custom/pkgs/misc/vim-plugins/vim-utils.nix:427:31, called from undefined position:
value is a set while a string was expected
```

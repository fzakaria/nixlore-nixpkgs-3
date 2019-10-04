From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc-bootstrap: missing bootstrap url for platform armv6l-linux
Date: Fri, 04 Oct 2019 17:52:52 +0000
Message-ID: <70411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70411
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I tried to install NextCloud on an old Raspberry Pi, but it fails with this error.

It is not really important for me. I wanted to use it for an art project...

```
[root@nixos:~]# nixos-rebuild switch --fast --option binary-caches http://nixos-arm.dezgeg.me/channel --option binary-cache-public-keys nixos-arm.dezgeg.me-1:xBaUKS3n17BZPKeyxL4JfbTqECsT+ysbDJz29kLFRW0=%
GC Warning: Bad initial heap size 100000 - ignoring it.
GC Warning: Bad initial heap size 100000 - ignoring it.
building the system configuration...
GC Warning: Bad initial heap size 100000 - ignoring it.
error: while evaluating the attribute 'config.system.build.toplevel' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:276:5:
while evaluating 'foldr' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:39:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:140:12:
while evaluating 'fold'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:42:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:46:8:
while evaluating 'showWarnings' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:133:18, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:137:10:
while evaluating 'foldr' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:39:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:133:23:
while evaluating 'fold'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:42:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:46:8:
while evaluating the attribute 'warnings' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:338:9:
while evaluating the option `warnings':
while evaluating the attribute 'isDefined' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:375:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:364:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:458:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:350:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:350:17:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:417:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:351:62:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:234:44:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:234:10, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:752:51, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:234:16:
while evaluating 'optional' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:241:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:753:7:
while evaluating the attribute 'serviceConfig.Type' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:338:9:
while evaluating the option `systemd.services.nextcloud-setup.serviceConfig':
while evaluating the attribute 'isDefined' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:375:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:364:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:458:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:350:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:350:17:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:417:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:351:62:
while evaluating the attribute 'condition' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:502:14:
while evaluating the attribute 'condition' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:502:14:
while evaluating the attribute 'script' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:338:9:
while evaluating the option `systemd.services.nextcloud-setup.script':
while evaluating the attribute 'isDefined' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:375:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:364:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:458:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:350:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:350:17:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:417:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:351:62:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:234:44:
while evaluating the attribute 'text' of the derivation 'nextcloud-occ' at /nix/store/0ngjqfvgns9zdac21vmd8n9x04vcwsd1-nixos-19.03.173553.6420e2649fa/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'text' of the derivation 'php.ini' at /nix/store/0ngjqfvgns9zdac21vmd8n9x04vcwsd1-nixos-19.03.173553.6420e2649fa/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'configureFlags' of the derivation 'php-imagick-3.4.3' at /nix/store/0ngjqfvgns9zdac21vmd8n9x04vcwsd1-nixos-19.03.173553.6420e2649fa/nixos/pkgs/build-support/build-pecl.nix:15:3:
while evaluating the attribute 'buildInputs' of the derivation 'imagemagick-6.9.9-34' at /nix/store/0ngjqfvgns9zdac21vmd8n9x04vcwsd1-nixos-19.03.173553.6420e2649fa/nixos/pkgs/applications/graphics/ImageMagick/default.nix:35:3:
while evaluating the attribute 'buildInputs' of the derivation 'djvulibre-3.5.27' at /nix/store/0ngjqfvgns9zdac21vmd8n9x04vcwsd1-nixos-19.03.173553.6420e2649fa/nixos/pkgs/applications/misc/djvulibre/default.nix:4:3:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'librsvg-2.44.12' at /nix/store/0ngjqfvgns9zdac21vmd8n9x04vcwsd1-nixos-19.03.173553.6420e2649fa/nixos/pkgs/development/libraries/librsvg/default.nix:11:3:
while evaluating the attribute 'configureFlags' of the derivation 'rustc-1.32.0' at /nix/store/0ngjqfvgns9zdac21vmd8n9x04vcwsd1-nixos-19.03.173553.6420e2649fa/nixos/pkgs/development/compilers/rust/rustc.nix:27:3:
while evaluating the attribute 'installPhase' of the derivation 'rustc-bootstrap-1.31.1' at /nix/store/0ngjqfvgns9zdac21vmd8n9x04vcwsd1-nixos-19.03.173553.6420e2649fa/nixos/pkgs/development/compilers/rust/binaryBuild.nix:22:5:
missing bootstrap url for platform armv6l-linux
```

**To Reproduce**
Steps to reproduce the behavior:
1. boot this image https://www.cs.helsinki.fi/u/tmtynkky/nixos-arm/installer/sd-image-armv6l-linux.img (19.03 beta from 2018)
2. set 19.03 stable channel
3. set configuration.nix to https://github.com/davidak/nixos-config/blob/0feba8cfdcb3c2e999b1b68c80930fe50053fc71/machines/cloud/configuration.nix
1. rebuild from community arm binary cache: `nixos-rebuild switch --fast --option binary-caches http://nixos-arm.dezgeg.me/channel --option binary-cache-public-keys nixos-arm.dezgeg.me-1:xBaUKS3n17BZPKeyxL4JfbTqECsT+ysbDJz29kLFRW0=%`

**Expected behavior**
No errors :)

**Metadata**
 - system: `"armv6l-linux"`
 - host os: `Linux 4.14.50, NixOS, 19.03.git.ca2ba44cab4 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `"nixos-19.03.173553.6420e2649fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rustc-bootstrap
# a list of nixos modules affected by the problem
module: nextcloud
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70411

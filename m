From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: replacement of openssl with libressl with a overlay results in infinite recursion
Date: Mon, 03 Jun 2019 08:19:04 +0000
Message-ID: <62589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62589
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've just updated my NixOS machine for the first time in a couple of months (following master) and my previously working override:
```
openssl = pkgs.libressl_2_9.override { fetchurl = pkgs.stdenv.fetchurlBoot; };
```

now fails to evaluate with the following output:

```
# nixos-rebuild dry-build --show-trace
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at /nix/nixpkgs/nixos/modules/system/activation/top-level.nix:274:5:
while evaluating 'foldr' at /nix/nixpkgs/lib/lists.nix:39:20, called from /nix/nixpkgs/nixos/modules/system/activation/top-level.nix:138:12:
while evaluating 'fold'' at /nix/nixpkgs/lib/lists.nix:42:15, called from /nix/nixpkgs/lib/lists.nix:46:8:
while evaluating anonymous function at /nix/nixpkgs/nixos/modules/system/activation/top-level.nix:131:50, called from undefined position:
while evaluating the attribute 'assertion' at /nix/nixpkgs/nixos/modules/config/nsswitch.nix:79:9:
while evaluating the attribute 'system.nssModules.path' at /nix/nixpkgs/nixos/modules/config/nsswitch.nix:60:11:
while evaluating 'makeSearchPathOutput' at /nix/nixpkgs/lib/strings.nix:142:5, called from /nix/nixpkgs/nixos/modules/config/nsswitch.nix:60:18:
while evaluating 'makeSearchPath' at /nix/nixpkgs/lib/strings.nix:122:5, called from /nix/nixpkgs/lib/strings.nix:142:11:
while evaluating anonymous function at /nix/nixpkgs/lib/strings.nix:123:77, called from undefined position:
while evaluating 'getOutput' at /nix/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /nix/nixpkgs/lib/types.nix:257:14, called from undefined position:
while evaluating the attribute 'value' at /nix/nixpkgs/lib/modules.nix:378:27:
while evaluating anonymous function at /nix/nixpkgs/lib/modules.nix:370:32, called from /nix/nixpkgs/lib/modules.nix:370:19:
while evaluating 'check' at /nix/nixpkgs/lib/types.nix:245:15, called from /nix/nixpkgs/lib/modules.nix:371:10:
while evaluating the attribute 'buildInputs' of the derivation 'systemd-239.20190219' at /nix/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:22:3:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'linux-headers-4.19.16' at /nix/nixpkgs/pkgs/os-specific/linux/kernel-headers/default.nix:10:5:
while evaluating the attribute 'patches' of the derivation 'perl-5.28.2' at /nix/nixpkgs/pkgs/development/interpreters/perl/default.nix:29:5:
while evaluating the attribute 'nativeBuildInputs' of the derivation '0001-Fix-missing-build-dependency-for-pods.patch' at /nix/nixpkgs/pkgs/build-support/fetchurl/default.nix:115:3:
while evaluating the attribute 'configureFlags' of the derivation 'curl-7.64.1' at /nix/nixpkgs/pkgs/tools/networking/curl/default.nix:27:3:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'libressl-2.9.2' at /nix/nixpkgs/pkgs/development/libraries/libressl/default.nix:6:5:
while evaluating the attribute 'buildInputs' of the derivation 'cmake-3.13.4' at /nix/nixpkgs/pkgs/development/tools/build-managers/cmake/default.nix:28:3:
while evaluating the attribute 'src' of the derivation 'pkg-config-0.29.2' at /nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'pkg-config-0.29.2.tar.gz' at /nix/nixpkgs/pkgs/build-support/fetchurl/default.nix:115:3:
infinite recursion encountered, at undefined position
```

It looks like a new `systemd` version since I last updated, but I'm not sure why that would cause this. I also noticed before there was some churn in the bootstrap versions of things.

Is the cause of this obvious?

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.10, NixOS, 19.09.git.e572b53 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62589

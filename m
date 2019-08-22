From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Package_=E2=80=98leksah-server-0.16.3.0=E2=80=99_is_marked_as_b?= =?utf-8?q?roken?=
Date: Thu, 22 Aug 2019 22:14:10 +0000
Message-ID: <67304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67304
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**

* try installing `haskellPackages.leksah`

**Expected behavior**

Leksah editor to be installed successfully.

**What actually happens**

> [root@nixos:/home/neo]# nixos-rebuild switch --show-trace
> building Nix...
> building the system configuration...
> error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-nixos-19.03.173322.67135fbcc5d' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:102:5:
> while evaluating the attribute 'system.activationScripts.script' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:68:9:
> while evaluating 'textClosureMap' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:70:35, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:89:18:
> while evaluating 'id' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:14:5, called from undefined position:
> while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:9:5:
> while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:77:38:
> while evaluating the attribute 'sources' of the derivation 'etc' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:12:5:
> while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
> while evaluating the attribute 'source' at undefined position:
> while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from undefined position:
> while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:338:9:
> while evaluating the option `environment.etc.sddm.conf.source':
> while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:370:5:
> while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:370:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:370:19:
> while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:245:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:371:10:
> while evaluating the attribute 'text' of the derivation 'sddm.conf' at /nix/store/l284cd4fp11gyr0cd9zs8l28z8shs3gd-nixos-19.03.173322.67135fbcc5d/nixos/pkgs/build-support/trivial-builders.nix:7:14:
> while evaluating the attribute 'text' of the derivation 'xsession-wrapper' at /nix/store/l284cd4fp11gyr0cd9zs8l28z8shs3gd-nixos-19.03.173322.67135fbcc5d/nixos/pkgs/build-support/trivial-builders.nix:7:14:
> while evaluating the attribute 'text' of the derivation 'xsession' at /nix/store/l284cd4fp11gyr0cd9zs8l28z8shs3gd-nixos-19.03.173322.67135fbcc5d/nixos/pkgs/build-support/trivial-builders.nix:7:14:
> while evaluating 'mkCases' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/display-managers/default.nix:30:13, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/display-managers/default.nix:156:11:
> while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:234:10, called from undefined position:
> while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/display-managers/default.nix:32:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:234:16:
> while evaluating 'concatMapStringsSep' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:88:5, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/display-managers/default.nix:34:28:
> while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/display-managers/default.nix:34:56, called from undefined position:
> while evaluating the attribute 'start' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/default.nix:74:13:
> while evaluating the attribute 'start' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/xfce.nix:112:7:
> while evaluating the attribute 'passAsFile' of the derivation 'system-path' at /nix/store/l284cd4fp11gyr0cd9zs8l28z8shs3gd-nixos-19.03.173322.67135fbcc5d/nixos/pkgs/build-support/trivial-builders.nix:7:14:
> while evaluating the attribute 'postPatch' of the derivation 'leksah-0.16.2.2' at /nix/store/l284cd4fp11gyr0cd9zs8l28z8shs3gd-nixos-19.03.173322.67135fbcc5d/nixos/pkgs/development/haskell-modules/generic-builder.nix:245:3:
> while evaluating the attribute 'handled' at /nix/store/l284cd4fp11gyr0cd9zs8l28z8shs3gd-nixos-19.03.173322.67135fbcc5d/nixos/pkgs/stdenv/generic/check-meta.nix:252:7:
> while evaluating 'handleEvalIssue' at /nix/store/l284cd4fp11gyr0cd9zs8l28z8shs3gd-nixos-19.03.173322.67135fbcc5d/nixos/pkgs/stdenv/generic/check-meta.nix:146:38, called from /nix/store/l284cd4fp11gyr0cd9zs8l28z8shs3gd-nixos-19.03.173322.67135fbcc5d/nixos/pkgs/stdenv/generic/check-meta.nix:253:14:
> Package ‘leksah-server-0.16.3.0’ in /nix/store/l284cd4fp11gyr0cd9zs8l28z8shs3gd-nixos-19.03.173322.67135fbcc5d/nixos/pkgs/development/haskell-modules/hackage-packages.nix:140053 is marked as broken, refusing to evaluate.
> 
> a) For `nixos-rebuild` you can set
>   { nixpkgs.config.allowBroken = true; }
> in configuration.nix to override this.
> 
> b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
>   { allowBroken = true; }
> to ~/.config/nixpkgs/config.nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67304

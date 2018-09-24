From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: doc: implement #12542
Date: Mon, 24 Sep 2018 19:09:53 +0000
Message-ID: <46193.c424090294@nixpkgs.nixlore.dev>
In-Reply-To: <46193@nixpkgs.nixlore.dev>
References: <46193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46193#issuecomment-424090294
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error update NixOS

```
sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
error: attribute 'manual' missing, at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/services/misc/nixos-manual.nix:57:39
```
with --show-trace
```
unpacking channels...
building Nix...
building the system configuration...
error: while evaluating the attribute 'installBootLoader' of the derivation 'nixos-system-NixOS-Local-19.03pre153447.2da6f215d31' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/pkgs/stdenv/generic/make-derivation.nix:177:11:
while evaluating the attribute 'text' of the derivation 'install-grub.sh' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/pkgs/stdenv/generic/make-derivation.nix:177:11:
while evaluating 'flip' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/trivial.nix:74:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/loader/grub/grub.nix:591:12:
while evaluating 'concatMapStrings' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/strings.nix:27:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/trivial.nix:74:19:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/loader/grub/grub.nix:591:53, called from undefined position:
while evaluating the attribute 'text' of the derivation 'grub-config.xml' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/pkgs/stdenv/generic/make-derivation.nix:177:11:
while evaluating the attribute 'extraEntries' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:336:9:
while evaluating the option `boot.loader.grub.extraEntries':
while evaluating the attribute 'isDefined' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:374:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:362:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:458:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:348:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:348:17:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:416:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:349:62:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:232:58:
while evaluating the attribute 'config.extraEntries' at /etc/nixos/services/rescue-boot.nix:44:3:
while evaluating the attribute 'config.system.build.toplevel' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/system/activation/top-level.nix:272:5:
while evaluating 'foldr' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/lists.nix:36:20, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/system/activation/top-level.nix:136:12:
while evaluating 'fold'' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/lists.nix:39:15, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/lists.nix:43:8:
while evaluating 'showWarnings' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/system/activation/top-level.nix:100:18, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/system/activation/top-level.nix:107:16:
while evaluating 'foldr' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/lists.nix:36:20, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/system/activation/top-level.nix:100:23:
while evaluating 'fold'' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/lists.nix:39:15, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/lists.nix:43:8:
while evaluating the attribute 'warnings' at undefined position:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:336:9:
while evaluating the option `warnings':
while evaluating the attribute 'isDefined' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:374:5:
while evaluating the attribute 'values' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:362:9:
while evaluating the attribute 'values' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:458:7:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:348:28, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:348:17:
while evaluating 'dischargeProperties' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:416:25, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:349:62:
while evaluating the attribute 'value' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:232:58:
while evaluating the attribute 'config.warnings' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/system/boot/systemd.nix:707:5:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/attrsets.nix:225:10, called from undefined position:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/system/boot/systemd.nix:707:51, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/attrsets.nix:225:16:
while evaluating 'optional' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/lists.nix:199:20, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/system/boot/systemd.nix:708:7:
while evaluating the attribute 'serviceConfig.Type' at undefined position:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:336:9:
while evaluating the option `systemd.services.nixos-manual.serviceConfig':
while evaluating the attribute 'mergedValue' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:369:5:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:369:32, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:369:19:
while evaluating 'merge' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/types.nix:276:20, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:372:8:
while evaluating 'filterAttrs' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/attrsets.nix:115:23, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/types.nix:277:35:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/attrsets.nix:116:29, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/attrsets.nix:116:18:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/types.nix:277:51, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/attrsets.nix:116:62:
while evaluating the attribute 'ExecStart' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/attrsets.nix:335:7:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/types.nix:277:86, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/attrsets.nix:335:15:
while evaluating the attribute 'optionalValue' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:376:5:
while evaluating the attribute 'values' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:362:9:
while evaluating the attribute 'values' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:458:7:
while evaluating anonymous function at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:348:28, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:348:17:
while evaluating 'dischargeProperties' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:416:25, called from /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/modules.nix:349:62:
while evaluating the attribute 'value' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/lib/types.nix:282:55:
while evaluating the attribute 'ExecStart' at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/services/misc/nixos-manual.nix:57:9:
while evaluating the attribute 'system.build.manual.manualHTMLIndex' at undefined position:
attribute 'manual' missing, at /nix/store/0hfq6hrgyv5r8zz6lflxwhglgzgws2sb-nixos-19.03pre153447.2da6f215d31/nixos/nixos/modules/services/misc/nixos-manual.nix:57:39
```

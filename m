From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: <nixpkgs-overlays> unusable in NixOS but still causes errors
Date: Fri, 14 Apr 2017 20:52:16 +0000
Message-ID: <24907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24907
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've written a trivial test overlay, and placed it in `<nixpkgs-overlays>`
```
self: super:
{
  neio = super.hello;
}
```
I know that it works, because I can do `nix-shell -p neio`.
I also know that it is imported when I run nixos-rebuild switch, because if I introduce an error, I can no longer run nixos-rebuild successfully. For example, here is what I get if I erase everything and have a blank file.
```
$ nixos-rebuild switch --no-build-nix --show-trace
error: while evaluating the attribute ‘system.build.nixos-rebuild’ at /etc/nixos/nixpkgs/nixos/modules/installer/tools/tools.nix:80:14:
while evaluating ‘makeProg’ at /etc/nixos/nixpkgs/nixos/modules/installer/tools/tools.nix:10:14, called from /etc/nixos/nixpkgs/nixos/modules/installer/tools/tools.nix:37:5:
while evaluating the module argument `pkgs' in "/etc/nixos/nixpkgs/nixos/modules/installer/tools/tools.nix":
while evaluating the attribute ‘_module.args.pkgs’ at /etc/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:73:45, called from /etc/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /etc/nixos/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `_module.args':
while evaluating the attribute ‘mergedValue’ at /etc/nixos/nixpkgs/lib/modules.nix:337:5:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:337:32, called from /etc/nixos/nixpkgs/lib/modules.nix:337:19:
while evaluating ‘merge’ at /etc/nixos/nixpkgs/lib/types.nix:201:20, called from /etc/nixos/nixpkgs/lib/modules.nix:340:8:
while evaluating ‘mapAttrs’ at /etc/nixos/nixpkgs/lib/attrsets.nix:198:17, called from /etc/nixos/nixpkgs/lib/types.nix:202:9:
while evaluating ‘filterAttrs’ at /etc/nixos/nixpkgs/lib/attrsets.nix:115:23, called from /etc/nixos/nixpkgs/lib/types.nix:202:35:
while evaluating ‘concatMap’ at /etc/nixos/nixpkgs/lib/lists.nix:96:18, called from /etc/nixos/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/types.nix:202:51, called from /etc/nixos/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute ‘pkgs_i686’ at /etc/nixos/nixpkgs/lib/attrsets.nix:334:7:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/types.nix:202:86, called from /etc/nixos/nixpkgs/lib/attrsets.nix:334:15:
while evaluating the attribute ‘optionalValue’ at /etc/nixos/nixpkgs/lib/modules.nix:344:5:
while evaluating ‘filterOverrides’ at /etc/nixos/nixpkgs/lib/modules.nix:417:21, called from /etc/nixos/nixpkgs/lib/modules.nix:326:18:
while evaluating ‘concatMap’ at /etc/nixos/nixpkgs/lib/lists.nix:96:18, called from /etc/nixos/nixpkgs/lib/modules.nix:423:8:
while evaluating ‘concatMap’ at /etc/nixos/nixpkgs/lib/lists.nix:96:18, called from /etc/nixos/nixpkgs/lib/modules.nix:321:17:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:321:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /etc/nixos/nixpkgs/lib/modules.nix:384:25, called from /etc/nixos/nixpkgs/lib/modules.nix:322:62:
while evaluating the attribute ‘value’ at /etc/nixos/nixpkgs/lib/types.nix:207:55:
while evaluating the attribute ‘pkgs_i686’ at /etc/nixos/nixpkgs/nixos/modules/misc/extra-arguments.nix:5:5:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/top-level/impure.nix:15:1, called from /etc/nixos/nixpkgs/nixos/modules/misc/extra-arguments.nix:5:17:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/top-level/default.nix:20:1, called from /etc/nixos/nixpkgs/pkgs/top-level/impure.nix:63:1:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/stdenv/booter.nix:42:1, called from /etc/nixos/nixpkgs/pkgs/top-level/default.nix:93:10:
while evaluating ‘foldr’ at /etc/nixos/nixpkgs/lib/lists.nix:34:20, called from /etc/nixos/nixpkgs/pkgs/stdenv/booter.nix:73:4:
while evaluating ‘fold'’ at /etc/nixos/nixpkgs/lib/lists.nix:37:15, called from /etc/nixos/nixpkgs/lib/lists.nix:41:8:
while evaluating ‘folder’ at /etc/nixos/nixpkgs/pkgs/stdenv/booter.nix:58:22, called from /etc/nixos/nixpkgs/lib/lists.nix:40:14:
while evaluating ‘allPackages’ at /etc/nixos/nixpkgs/pkgs/top-level/default.nix:83:17, called from /etc/nixos/nixpkgs/pkgs/stdenv/booter.nix:69:10:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/top-level/stage.nix:12:1, called from /etc/nixos/nixpkgs/pkgs/top-level/default.nix:83:26:
while evaluating ‘fix’ at /etc/nixos/nixpkgs/lib/trivial.nix:56:9, called from /etc/nixos/nixpkgs/pkgs/top-level/stage.nix:150:3:
while evaluating ‘extends’ at /etc/nixos/nixpkgs/lib/trivial.nix:81:24, called from /etc/nixos/nixpkgs/lib/trivial.nix:56:20:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/top-level/impure.nix:47:14, called from undefined position:
syntax error, unexpected $end, at /etc/nixos/overlays/trivial/default.nix:1:1
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at /etc/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:251:5:
while evaluating ‘foldr’ at /etc/nixos/nixpkgs/lib/lists.nix:34:20, called from /etc/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:132:12:
while evaluating ‘fold'’ at /etc/nixos/nixpkgs/lib/lists.nix:37:15, called from /etc/nixos/nixpkgs/lib/lists.nix:41:8:
while evaluating ‘showWarnings’ at /etc/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:98:18, called from /etc/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:105:16:
while evaluating ‘foldr’ at /etc/nixos/nixpkgs/lib/lists.nix:34:20, called from /etc/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:98:23:
while evaluating ‘fold'’ at /etc/nixos/nixpkgs/lib/lists.nix:37:15, called from /etc/nixos/nixpkgs/lib/lists.nix:41:8:
while evaluating the attribute ‘warnings’ at /etc/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:73:45, called from /etc/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /etc/nixos/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `warnings':
while evaluating the attribute ‘isDefined’ at /etc/nixos/nixpkgs/lib/modules.nix:342:5:
while evaluating ‘filterOverrides’ at /etc/nixos/nixpkgs/lib/modules.nix:417:21, called from /etc/nixos/nixpkgs/lib/modules.nix:326:18:
while evaluating ‘concatMap’ at /etc/nixos/nixpkgs/lib/lists.nix:96:18, called from /etc/nixos/nixpkgs/lib/modules.nix:423:8:
while evaluating ‘concatMap’ at /etc/nixos/nixpkgs/lib/lists.nix:96:18, called from /etc/nixos/nixpkgs/lib/modules.nix:321:17:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:321:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /etc/nixos/nixpkgs/lib/modules.nix:384:25, called from /etc/nixos/nixpkgs/lib/modules.nix:322:62:
while evaluating the attribute ‘value’ at /etc/nixos/nixpkgs/lib/modules.nix:214:48:
while evaluating the attribute ‘config.warnings’ at /etc/nixos/nixpkgs/nixos/modules/tasks/network-interfaces-scripted.nix:54:7:
while evaluating ‘flatten’ at /etc/nixos/nixpkgs/lib/lists.nix:107:13, called from /etc/nixos/nixpkgs/nixos/modules/tasks/network-interfaces-scripted.nix:54:18:
while evaluating ‘mapAttrsToList’ at /etc/nixos/nixpkgs/lib/attrsets.nix:223:23, called from /etc/nixos/nixpkgs/nixos/modules/tasks/network-interfaces-scripted.nix:54:27:
while evaluating the attribute ‘bonds’ at /etc/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:73:45, called from /etc/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating ‘isType’ at /etc/nixos/nixpkgs/lib/types.nix:13:18, called from /etc/nixos/nixpkgs/lib/modules.nix:74:14:
while evaluating the attribute ‘bonds’ at /etc/nixos/nixpkgs/lib/modules.nix:196:7:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/lists.nix:180:28, called from /etc/nixos/nixpkgs/lib/modules.nix:212:23:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:212:30, called from /etc/nixos/nixpkgs/lib/lists.nix:180:34:
while evaluating ‘isType’ at /etc/nixos/nixpkgs/lib/types.nix:13:18, called from /etc/nixos/nixpkgs/lib/modules.nix:212:33:
while evaluating the attribute ‘options’ at /etc/nixos/nixpkgs/lib/modules.nix:202:42:
while evaluating the attribute ‘options.bonds’ at /etc/nixos/nixpkgs/nixos/modules/tasks/network-interfaces.nix:562:5:
while evaluating the module argument `utils' in "/etc/nixos/nixpkgs/nixos/modules/tasks/network-interfaces.nix":
while evaluating the attribute ‘_module.args.utils’ at /etc/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:73:45, called from /etc/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /etc/nixos/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `_module.args':
while evaluating the attribute ‘mergedValue’ at /etc/nixos/nixpkgs/lib/modules.nix:337:5:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:337:32, called from /etc/nixos/nixpkgs/lib/modules.nix:337:19:
while evaluating ‘merge’ at /etc/nixos/nixpkgs/lib/types.nix:201:20, called from /etc/nixos/nixpkgs/lib/modules.nix:340:8:
while evaluating ‘mapAttrs’ at /etc/nixos/nixpkgs/lib/attrsets.nix:198:17, called from /etc/nixos/nixpkgs/lib/types.nix:202:9:
while evaluating ‘filterAttrs’ at /etc/nixos/nixpkgs/lib/attrsets.nix:115:23, called from /etc/nixos/nixpkgs/lib/types.nix:202:35:
while evaluating ‘concatMap’ at /etc/nixos/nixpkgs/lib/lists.nix:96:18, called from /etc/nixos/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/types.nix:202:51, called from /etc/nixos/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute ‘pkgs_i686’ at /etc/nixos/nixpkgs/lib/attrsets.nix:334:7:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/types.nix:202:86, called from /etc/nixos/nixpkgs/lib/attrsets.nix:334:15:
while evaluating the attribute ‘optionalValue’ at /etc/nixos/nixpkgs/lib/modules.nix:344:5:
while evaluating ‘filterOverrides’ at /etc/nixos/nixpkgs/lib/modules.nix:417:21, called from /etc/nixos/nixpkgs/lib/modules.nix:326:18:
while evaluating ‘concatMap’ at /etc/nixos/nixpkgs/lib/lists.nix:96:18, called from /etc/nixos/nixpkgs/lib/modules.nix:423:8:
while evaluating ‘concatMap’ at /etc/nixos/nixpkgs/lib/lists.nix:96:18, called from /etc/nixos/nixpkgs/lib/modules.nix:321:17:
while evaluating anonymous function at /etc/nixos/nixpkgs/lib/modules.nix:321:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /etc/nixos/nixpkgs/lib/modules.nix:384:25, called from /etc/nixos/nixpkgs/lib/modules.nix:322:62:
while evaluating the attribute ‘value’ at /etc/nixos/nixpkgs/lib/types.nix:207:55:
while evaluating the attribute ‘pkgs_i686’ at /etc/nixos/nixpkgs/nixos/modules/misc/extra-arguments.nix:5:5:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/top-level/impure.nix:15:1, called from /etc/nixos/nixpkgs/nixos/modules/misc/extra-arguments.nix:5:17:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/top-level/default.nix:20:1, called from /etc/nixos/nixpkgs/pkgs/top-level/impure.nix:63:1:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/stdenv/booter.nix:42:1, called from /etc/nixos/nixpkgs/pkgs/top-level/default.nix:93:10:
while evaluating ‘foldr’ at /etc/nixos/nixpkgs/lib/lists.nix:34:20, called from /etc/nixos/nixpkgs/pkgs/stdenv/booter.nix:73:4:
while evaluating ‘fold'’ at /etc/nixos/nixpkgs/lib/lists.nix:37:15, called from /etc/nixos/nixpkgs/lib/lists.nix:41:8:
while evaluating ‘folder’ at /etc/nixos/nixpkgs/pkgs/stdenv/booter.nix:58:22, called from /etc/nixos/nixpkgs/lib/lists.nix:40:14:
while evaluating ‘allPackages’ at /etc/nixos/nixpkgs/pkgs/top-level/default.nix:83:17, called from /etc/nixos/nixpkgs/pkgs/stdenv/booter.nix:69:10:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/top-level/stage.nix:12:1, called from /etc/nixos/nixpkgs/pkgs/top-level/default.nix:83:26:
while evaluating ‘fix’ at /etc/nixos/nixpkgs/lib/trivial.nix:56:9, called from /etc/nixos/nixpkgs/pkgs/top-level/stage.nix:150:3:
while evaluating ‘extends’ at /etc/nixos/nixpkgs/lib/trivial.nix:81:24, called from /etc/nixos/nixpkgs/lib/trivial.nix:56:20:
while evaluating anonymous function at /etc/nixos/nixpkgs/pkgs/top-level/impure.nix:47:14, called from undefined position:
syntax error, unexpected $end, at /etc/nixos/overlays/trivial/default.nix:1:1
```
However, if I try to reference the new package that I added from within my system-wide configuration, it doesn't work. For example, adding this to /etc/nixos/configuration.nix
```
  environment.systemPackages = with pkgs; [ neio ];
```
yields
```
$ nixos-rebuild switch --no-build-nix
building the system configuration...
error: undefined variable ‘neio’ at /etc/nixos/configuration/default.nix:30:45
(use ‘--show-trace’ to show detailed location information)
```
### Steps to reproduce

add the overlay described above, try to reference it from systemwide configuration.

## Technical details

Note that I've included my nonstandard NIX_PATH
```
$ nixos-version
17.09.git.0a6a063 (Hummingbird)
$ nix-env --version
nix-env (Nix) 1.11.8
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09.git.0a6a06346a"
$ echo $NIX_PATH
/etc/nixos:nixos-config=/etc/nixos/configuration:nixpkgs-overlays=/etc/nixos/overlays
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24907

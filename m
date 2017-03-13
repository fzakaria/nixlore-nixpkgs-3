From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XMonad extraPackages - value is a list while a set was expected,
Date: Mon, 13 Mar 2017 22:26:12 +0000
Message-ID: <23869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23869
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is directly from the XMonad module/documentation:
```
extraPackages = mkOption {
        default = self: [];
        example = literalExample ''
          haskellPackages: [
            haskellPackages.xmonad-contrib
            haskellPackages.monad-logger
          ]
        '';
        description = ''
          Extra packages available to ghc when rebuilding Xmonad. The
          value must be a function which receives the attrset defined
          in <varname>haskellPackages</varname> as the sole argument.
        '';
      };
```
So I added an `extraPackages` block to my configuration.
```
windowManager.xmonad = {
        enable = true;
        enableContribAndExtras = true;
        extraPackages = haskellPackages: [
            haskellPackages.xmobar
        ];
      };
```
But upon `nixos-rebuild boot`, I get:
```
building the system configuration...
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘nixos-system-nixus-17.03beta391.2d817a3’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:105:7:
while evaluating the attribute ‘sources’ of the derivation ‘etc’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute ‘source’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:300:9:
while evaluating the option `environment.etc.systemd/system.source':
while evaluating the attribute ‘mergedValue’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:19:
while evaluating ‘check’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:168:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:328:10:
while evaluating the attribute ‘buildCommand’ of the derivation ‘system-units’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘text’ of the derivation ‘unit-dbus.service’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘text’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:300:9:
while evaluating the option `systemd.units.dbus.service.text':
while evaluating the attribute ‘isDefined’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:332:5:
while evaluating ‘filterOverrides’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:407:21, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:316:18:
while evaluating ‘concatMap’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:413:8:
while evaluating ‘concatMap’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:311:17:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:311:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:374:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:312:62:
while evaluating the attribute ‘value’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:204:48:
while evaluating the attribute ‘config.text’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:326:7:
while evaluating ‘commonUnitText’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:310:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:326:14:
while evaluating ‘attrsToSection’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd-lib.nix:90:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:312:9:
while evaluating ‘mapAttrsToList’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:223:23, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd-lib.nix:91:33:
while evaluating the attribute ‘unitConfig’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:300:9:
while evaluating the option `systemd.services.dbus.unitConfig':
while evaluating the attribute ‘mergedValue’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:19:
while evaluating ‘merge’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:201:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:330:8:
while evaluating ‘mapAttrs’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:198:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:202:9:
while evaluating ‘filterAttrs’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:115:23, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:202:35:
while evaluating ‘concatMap’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:202:51, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute ‘X-Restart-Triggers’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:334:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:202:86, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:334:15:
while evaluating the attribute ‘optionalValue’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:334:5:
while evaluating ‘filterOverrides’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:407:21, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:316:18:
while evaluating ‘concatMap’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:413:8:
while evaluating ‘concatMap’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:79:18, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:311:17:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:311:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:374:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:312:62:
while evaluating the attribute ‘value’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:207:55:
while evaluating the attribute ‘X-Restart-Triggers’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:227:13:
while evaluating the attribute ‘serviceDirectories’ of the derivation ‘dbus-1’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:180:14, called from undefined position:
while evaluating the attribute ‘value’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:335:27:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:19:
while evaluating ‘check’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:168:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:328:10:
while evaluating the attribute ‘pkgs’ of the derivation ‘system-path’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘buildCommand’ of the derivation ‘xmonad-with-packages’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/applications/window-managers/xmonad/wrapper.nix:6:3:
while evaluating ‘ghcWithPackages’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/default.nix:89:27, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/applications/window-managers/xmonad/wrapper.nix:4:13:
while evaluating ‘withPackages’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/default.nix:51:22, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/default.nix:89:39:
while evaluating ‘callPackage’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/default.nix:49:26, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/default.nix:51:32:
while evaluating ‘callPackageWithScope’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/default.nix:43:42, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/default.nix:49:32:
while evaluating ‘callPackageWith’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/customisation.nix:95:35, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/default.nix:43:49:
while evaluating ‘makeOverridable’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/customisation.nix:54:24, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/customisation.nix:99:8:
while evaluating anonymous function at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/with-packages-wrapper.nix:1:1, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/customisation.nix:56:12:
while evaluating ‘closePropagation’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/deprecated.nix:227:22, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/with-packages-wrapper.nix:45:57:
while evaluating ‘uniqList’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/deprecated.nix:158:14, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/deprecated.nix:227:29:
while evaluating ‘go’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/deprecated.nix:159:19, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/deprecated.nix:165:8:
while evaluating ‘innerClosePropagation’ at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/deprecated.nix:210:33, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/lib/deprecated.nix:227:52:
while evaluating anonymous function at /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/applications/window-managers/xmonad/wrapper.nix:4:30, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/development/haskell-modules/default.nix:89:53:
while evaluating ‘packages’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/x11/window-managers/xmonad.nix:9:16, called from /nix/store/983zln9x5rsyd0v0wavchg7i023jnny5-nixos-17.03beta391.2d817a3/nixos/pkgs/applications/window-managers/xmonad/wrapper.nix:4:55:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/options.nix:54:38, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/x11/window-managers/xmonad.nix:9:22:
while evaluating ‘mergeDefaultOption’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/options.nix:51:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/options.nix:54:41:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/options.nix:77:20, called from undefined position:
value is a list while a set was expected, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/options.nix:77:23
```
The strange thing is that this works fine in 16.09, but not in unstable/17.03-beta.
However, I have not been able to figure out the diff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23869

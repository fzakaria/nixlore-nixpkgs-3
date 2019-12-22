From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All options should have types
Date: Sun, 22 Dec 2019 19:50:18 +0000
Message-ID: <76184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76184
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

To make the usage of options and errors more clear, every option should have a type.
Currently, ~~more than 300 199 151 117 27 20~~ 18 options don't have a type.

**To Reproduce**
Steps to reproduce the behavior:
```nix
let
  config = { };
  pkgs = import ./. {};
  lib = import ./lib;

  scrubDerivations = namePrefix: pkgSet: lib.mapAttrs
    (name: value:
      let wholeName = "${namePrefix}.${name}"; in
      if lib.isAttrs value then
        scrubDerivations wholeName value
        // (lib.optionalAttrs (lib.isDerivation value) { outPath = "\${${wholeName}}"; })
      else value
    )
    pkgSet;

  scrubbedEval = lib.evalModules {
    modules = import ./nixos/modules/module-list.nix;
    specialArgs = {
      pkgs = scrubDerivations "pkgs" pkgs;
    };
  };

  manual = import ./nixos/doc/manual {
    inherit config pkgs;
    inherit (scrubbedEval) options;
    version = "master";
    revision = "master";
  };
in manual.optionsJSON
```
```bash
jsonFile="$(NIX_PATH='' nix-build types.nix)/share/doc/nixos/options.json"
jq -r 'to_entries[] | select(.value.type == "unspecified") | [ "`" + .key + "`", "[" + .value.declarations[0] + "](../blob/master/" + .value.declarations[0] + ")" ] | join(" - ")' < "${jsonFile}" | sed 's/^\(.*\)$/- [ ] \1/g'
```
**Expected behavior**

All options should have a type.

**Additional context**

Options without types:

- [x] `dysnomia.components` - [nixos/modules/services/misc/dysnomia.nix](../blob/master/nixos/modules/services/misc/dysnomia.nix) → #149416
- [x] `dysnomia.containers` - [nixos/modules/services/misc/dysnomia.nix](../blob/master/nixos/modules/services/misc/dysnomia.nix) → #149416
- [x] `dysnomia.extraContainerPaths` - [nixos/modules/services/misc/dysnomia.nix](../blob/master/nixos/modules/services/misc/dysnomia.nix) → #149416
- [x] `dysnomia.extraContainerProperties` - [nixos/modules/services/misc/dysnomia.nix](../blob/master/nixos/modules/services/misc/dysnomia.nix) → #149416
- [x] `dysnomia.extraModulePaths` - [nixos/modules/services/misc/dysnomia.nix](../blob/master/nixos/modules/services/misc/dysnomia.nix) → #149416
- [x] `dysnomia.properties` - [nixos/modules/services/misc/dysnomia.nix](../blob/master/nixos/modules/services/misc/dysnomia.nix) → #149416
- [x] `hardware.pcmcia.config` - [nixos/modules/hardware/pcmcia.nix](../blob/master/nixos/modules/hardware/pcmcia.nix) → #149415
- [x] `security.pam.loginLimits` - [nixos/modules/security/pam.nix](../blob/master/nixos/modules/security/pam.nix) → #149412
- [x] `security.pam.services.<name>.limits` - [nixos/modules/security/pam.nix](../blob/master/nixos/modules/security/pam.nix) → #149412
- [x] `services.hoogle.haskellPackages` - [nixos/modules/services/development/hoogle.nix](../blob/master/nixos/modules/services/development/hoogle.nix) → #149415
- [ ] `services.nsd.zones.<name>.children` - [nixos/modules/services/networking/nsd.nix](../blob/master/nixos/modules/services/networking/nsd.nix) → #149415
- [ ] `services.unbound.stateDir` - [nixos/modules/services/networking/unbound.nix](../blob/master/nixos/modules/services/networking/unbound.nix) → #141730
- [ ] `services.vsftpd.userlist` - [nixos/modules/services/networking/vsftpd.nix](../blob/master/nixos/modules/services/networking/vsftpd.nix) → #111441
- [ ] `services.xserver.displayManager.session` - [nixos/modules/services/x11/display-managers/default.nix](../blob/master/nixos/modules/services/x11/display-managers/default.nix) → #141760
- [x] `services.xserver.windowManager.xmonad.haskellPackages` - [nixos/modules/services/x11/window-managers/xmonad.nix](../blob/master/nixos/modules/services/x11/window-managers/xmonad.nix) → #149415
- [x] `specialisation.<name>.configuration` - [nixos/modules/system/activation/top-level.nix](../blob/master/nixos/modules/system/activation/top-level.nix) → #143207

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76184

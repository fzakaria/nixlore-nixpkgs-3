From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: environment.variables -> environment.sessionVariables breakage
Date: Sun, 22 Jun 2014 12:57:22 +0000
Message-ID: <3049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3049
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @wizeman reported, 13befa3979d6ac98a96880fba9a3239bc333e644 has resulted in some breakage. I noticed it because I had sane enabled and attempted a fix for the sane module in 74cd7cb3c8233436d79554f4ddb7dbbe554fa36c , is that the correct way to fix it? There are a few other places which look like they will also be affected:

```
$ git grep "environment\.variables"
nixos/modules/config/fonts/fontconfig.nix:    environment.variables.FONTCONFIG_FILE = "/etc/fonts/fonts.conf";
nixos/modules/config/shells-environment.nix:    environment.variables = mkOption {
nixos/modules/config/shells-environment.nix:    environment.variables = config.environment.sessionVariables;
nixos/modules/profiles/installation-device.nix:    environment.variables.GC_INITIAL_HEAP_SIZE = "100000";
nixos/modules/programs/environment.nix:    environment.variables =
nixos/modules/services/hardware/sane.nix:    environment.variables = {
nixos/modules/services/x11/desktop-managers/gnome3.nix:    environment.variables.GIO_EXTRA_MODULES = [ "${gnome3.dconf}/lib/gio/modules"
nixos/modules/services/x11/desktop-managers/xfce.nix:    environment.variables.GIO_EXTRA_MODULES = [ "${pkgs.xfce.gvfs}/lib/gio/modules" ];
nixos/modules/system/boot/modprobe.nix:    environment.variables.MODULE_DIR = "/run/current-system/kernel-modules/lib/modules";
nixos/tests/misc.nix:      environment.variables.EDITOR = mkOverride 0 "emacs";
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3049

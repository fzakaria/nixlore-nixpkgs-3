From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xserver.displayManager does not correctly deprecate xserver.desktopManager and xserver.windowManager
Date: Sat, 25 Apr 2020 15:57:13 +0000
Message-ID: <86009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86009
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Per the [20.03 release notes](https://nixos.org/nixos/manual/release-notes.html#sec-release-20.03), `services.xserver.desktopManager.default` and `services.xserver.windowManager.default` were replaced by `services.xserver.displayManager.defaultSession`, which must be a string formatted like `"${desktopManager}+${displayManager}"`.

Using xmonad with no desktop manager, this string should be `"none+xmonad"` (see [this test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/xmonad.nix), but `nixos-rebuild` throws an error saying the setting is not a valid session name, preventing upgrade from 19.09 to 20.03. When `services.xserver.windowManager.xmonad.enable = true` is set at the same time as the new services.xserver.displayManager.defaultSession setting, `nixos-rebuild` does not throw an error and proceeds with the build.

Furthermore, the error message returned by `nixos-rebuild` contains an empty list of suggested values for this setting.

**To Reproduce**
Steps to reproduce the behavior:
1. Replace services.xserver.desktopManager.default and services.xserver.windowManager.default declarations with services.xserver.displayManager.defaultSession, containing the string "none+xmonad".
2. Execute a `nixos-rebuild`.

**Expected behavior**
`nixos-rebuild switch` should begin building the new configuration.

**Screenshots**
> unpacking channels...
> building Nix...
> building the system configuration...
> trace: Default graphical session, 'none+xmonad', not found.
> Valid names for 'services.xserver.displayManager.defaultSession' are:
>
>
>error: The option value 'services.xserver.displayManager.defaultSession' in '/etc/nixos/configuration.nix' is not of type 'session name'.
>(use '--show-trace' to show detailed location information)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.32, NixOS, 19.09.2407.b67bc34d4e3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.03, home-manager-20.03, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86009

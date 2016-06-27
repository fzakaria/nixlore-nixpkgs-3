From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nobody` user shown in LightDM login screen
Date: Mon, 27 Jun 2016 18:04:19 +0000
Message-ID: <16557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16557
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I use X11 and set my display manager to LightDM (`services.xserver.displayManager.lightdm.enable = true`), then go to log in via LightDM, the `nobody` user account is shown in LightDM's menu of user accounts available to log in to, complete with its GECOS description of "Unprivileged account (don't use!)".

By default, the `services.xserver` module has the display manager hide the `nobody` user account [(1)](https://github.com/NixOS/nixpkgs/blob/331fa2feff8cbdca5cc831d1fae36d9505618124/nixos/modules/services/x11/display-managers/default.nix#L209). However, the `nix` module overrides this default to hide its `nixbld` user accounts [(2)](https://github.com/NixOS/nixpkgs/blob/1d4b21ef42a41fcecc254f61f279ad306f41e6b3/nixos/modules/services/misc/nix-daemon.nix#L413), incidentally causing LightDM to not hide `nobody`.

SLiM and SDDM don't seem to be affected — SLiM doesn't list user accounts anyway, and SDDM seems to filter out `nobody` on its own initiative.
### Steps to reproduce

To see that the `nix` module overrides the `services.xserver` module's default of hiding `nobody`:

```
$ nixos-option services.xserver.displayManager.hiddenUsers
```

To see the result, log in with LightDM with no further configuration of `server.xserver.displayManager.hiddenUsers`.
## Technical details
- System: NixOS `16.09pre85639.453086a (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: "16.09pre85639.453086a"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16557

From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Feh_is_added_to_the_system_PATH_when_=E2=80=9Conly=E2=80=9D_Xfc?= =?utf-8?q?e_is_enabled.?=
Date: Tue, 02 Aug 2016 12:59:48 +0000
Message-ID: <17450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17450
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently the `(none)` DE is always enabled, see https://github.com/NixOS/nixpkgs-channels/blob/e781a8257b4312f6b138c7d0511c77d8c06ed819/nixos/modules/services/x11/desktop-managers/none.nix

Because of that, feh is always added to system PATH, in here:

https://github.com/NixOS/nixpkgs-channels/blob/e781a8257b4312f6b138c7d0511c77d8c06ed819/nixos/modules/services/x11/desktop-managers/default.nix#L82-L83

… because in here:

https://github.com/NixOS/nixpkgs-channels/blob/e781a8257b4312f6b138c7d0511c77d8c06ed819/nixos/modules/services/x11/desktop-managers/default.nix#L43-L52

… `needBGPackages` is always true, as the `list` always contains `none`, which doesn’t define `bgSupport = true`.

This whole code is totally pointless if we cannot turn `(none)` off.

**Idea: let’s make `(none)` optional, but by default turned on, not to break people’s setups.**

How I stumbled upon this? While configuring a machine for my mom, with Xfce enabled, I’ve noticed that feh is the default app for opening images, while it shouldn’t even be in `PATH`.
### Steps to reproduce

Turn on Xfce, open file manager, double click on a photo ⇒ feh opens instead of Xfce’s Ristretto.
## Technical details
- System: 16.03.1162.1425a1f (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.1162.1425a1f"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17450

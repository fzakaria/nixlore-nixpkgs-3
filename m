From: "maratbn" <maratbn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE Touchpad configuration UI not compatible with 'services.xserver.libinput.enable' set to 'true'.
Date: Fri, 06 Oct 2017 03:37:23 +0000
Message-ID: <30148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30148
X-GitHub-Login: maratbn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
XFCE Touchpad configuration UI not compatible with `services.xserver.libinput.enable` set to `true`.  Specifically, the 'Touchpad' tab in the UI is missing even when the touchpad device is selected via the combo box.  Problem is resolved by replacing `services.xserver.libinput.enable` by `services.xserver.synaptics.enable`.


### Steps to reproduce
(1) Have your `/etc/nixos/configuration.nix` include the lines `services.xserver.libinput.enable = true;` and `services.xserver.desktopManager.xfce.enable = true;`
(2) Run `nixos-rebuild switch`.
(3) Reboot to insure the new settings took effect.
(4) Login into an XFCE session.
(5) Go to 'Applications' -> 'Settings' -> 'Mouse and Touchpad'.  This will cause the 'Mouse and Touchpad' configuration window to appear.
(6) Select the touchpad device ('AlpsPS/2 ALPS DualPoint TouchPad' in my particular case) from the combo box.  Observe that the 'Buttons and Feedback' tab will be present, but the 'Touchpad' tab that allows configuring touchpad-specific settings, such as 'Tap touchpad to click' will be absent.
(7) Replace the line `services.xserver.libinput.enable = true;` in `/etc/nixos/configuration.nix` by `services.xserver.synaptics.enable = true;`
(8) Run `nixos-rebuild switch`.
(9) Reboot your system to insure that the new settings will take effect.
(10) Login into an XFCE session.
(11) Go back to 'Applications' -> 'Settings' -> 'Mouse and Touchpad'.
(6) Select that same touchpad device from the combo box as in step (6).  Observe that this time the 'Touchpad' tab with the touchpad-specific settings will be present in the UI.

## Technical details

* System: `17.09.1462.07ca7b64d2 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: `17.09.1462.07ca7b64d2`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30148

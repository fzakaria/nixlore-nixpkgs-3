From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway: Optimal NixOS integration
Date: Wed, 13 Mar 2019 22:06:28 +0000
Message-ID: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended as an issue to collect and track possible improvements and feedback in general. Feedback form users is welcome (what is difficult, does not work, could be improved, are packages missing, etc.).

Possible improvements (feel free to propose additions and notify me of updates):
- [x] Read all configurations from `/etc` and fallback to `/nix/store` for non NixOS systems (#60319)
- Should we install the default wallpaper? (see https://github.com/NixOS/nixpkgs/pull/57414#discussion_r265056873)
  - We could e.g. install them into another output and introduce an option to enable/disable them.
  - `/run/current-system/backgrounds/sway` or `/run/current-system/wallpapers/sway` would probably work well, but unfortunately only on NixOS
- [ ] [systemd integration](https://github.com/swaywm/sway/wiki/Systemd-integration) (user units) - WIP: https://github.com/NixOS/nixpkgs/pull/54627#issuecomment-462736971
- [x] Login manager integration (e.g. SDDM) - https://github.com/swaywm/sway/issues/100
  - Might work with `services.xserver.displayManager.extraSessionFilePackages = [sway];`
  - Nixpkgs issue: https://github.com/NixOS/nixpkgs/issues/39871
  - Sway's desktop/session file: https://github.com/swaywm/sway/blob/master/sway.desktop
  - Implementation:
    - `services.xserver.displayManager.session`
    - Probably needs to be modified for Wayland-only sessions (and it's unsure which login/display managers properly support Wayland sessions - IIRC this was still problematic a few months ago, but I could be wrong)
    - See: [nixos/modules/services/x11/display-managers/default.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix)
      - Search for `share/wayland-sessions`
- [ ] Proper initialization / environment setup via graphical login/display managers
  - See #109546.
- Copying `/etc/sway/config` is not optimal because the file in the Nix store is read-only (-> the configuration in `~/.config/sway/config` will be read-only). We could consider copying the example configuration file to `/etc` (instead of symlinking it) and change the permissions.
- Track `sway-security`
- Compare the setup script (D-Bus, etc.) to the ones for X11
  - Unify these for X11 and Wayland?
- [ ] Enable a few `extraSessionCommands` by default?
  - See https://github.com/swaywm/sway/wiki/Running-programs-natively-under-wayland
  - `QT_QPA_PLATFORM=wayland-egl` is problematic sometimes as the Wayland backend for QT is unfortunately broken from time to time in nixpkgs. Maybe we should add a test.
  - https://git.sr.ht/~emersion/dotfiles/tree/master/item/bin/sway-run
- Rename the Sway wrapper to `sway-run` or `sway-launch` (similar to `weston-launch`)?
  - That way one could use the unwrapped Sway more easily (e.g. for `sway --version`)

Useful software (for Wayland in general) in nixpkgs:
- [x] swayidle: idle management daemon
- [x] swaylock: lock screen
- [x] mako: notification daemon
- [x] grim: screenshot tool
- [x] slurp: interactive region selection
- [x] wf-recorder: video capture tool (https://github.com/NixOS/nixpkgs/pull/57662)
- [x] waybar: alternative panel (https://github.com/NixOS/nixpkgs/pull/54627)
- [ ] virtboard: on-screen keyboard (https://github.com/NixOS/nixpkgs/pull/57614)
- [x] wl-clipboard: xclip replacement
- [x] wallutils: fancy wallpaper manager (https://github.com/NixOS/nixpkgs/pull/59878)
- [x] light / brightnessctl: backlight management
- [x] bemenu: Dynamic menu library and client program inspired by dmenu (Wayland, ncurses, and X11)
- [x] wdisplays: Basically an ARandR equivalent for Wayland (see https://github.com/NixOS/nixpkgs/issues/81825)
- [ ] sgtk-menu: GTK launcher for sway & other WMs w/ menu, dmenu, application grid and button bar (see https://github.com/NixOS/nixpkgs/issues/78370)
- [x] ~~wshowkeys (WIP: #83687)~~
- [x] sway-contrib (grimshot, etc.): #88577
- [x] wlsunset (#103606)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57602

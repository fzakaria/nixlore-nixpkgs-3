From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xfce4 logout not working
Date: Sun, 15 May 2016 10:42:00 +0000
Message-ID: <15474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15474
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS unstable, when trying to logout (or reboot, or shutdown) of Xfce using its logout window, the action is not completed and Xfce continues to run and manage my windows.

In a second try to logout a dialog appears the error message:
```
Failed to run action "Log Out..."

Session manager must be in idle state when requesting a shutdown
```
![screenshot - 05152016 - 07 35 48 am](https://cloud.githubusercontent.com/assets/1217934/15273422/ac0b0450-1a6f-11e6-9afe-39cc42fd8361.png)
### Steps to reproduce
1. Launch the `Log Out` dialog window in the Xfce menu.
2. Click the `Log out` button. The action is not completed.
3. Relaunch the `Log Out` dialog window in the Xfce menu. An error dialog window appears.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

  NixOS 16.09pre83100.25e3c09 (Flounder)
- Nix version: (run `nix-env --version`)

  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

  "16.09pre83100.25e3c09"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15474

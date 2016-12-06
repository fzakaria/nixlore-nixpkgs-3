From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.hideProcessInformation prevents systemctl reboot issued by a regular user from working
Date: Tue, 06 Dec 2016 16:10:31 +0000
Message-ID: <20948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20948
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `security.hideProcessInformation = true`, a regular user logged in locally (as the only `seat`) cannot run `systemctl reboot`, `poweroff`, `suspend`, `halt`, `hibernate` etc.

This ability is a convenience for desktop systemd users. **E.g. this issue prevents GNOME’s power buttons (restart, power off, hibernate) from working.**

### Steps to reproduce

1. Set `security.hideProcessInformation = true`.
1. As a regular user logged in locally (i.e. not over SSH), run `systemctl reboot` (or just `reboot`, it’s the same).
1. You’ll get:
    ```
    Failed to set wall message, ignoring: Interactive authentication required.
    Failed to reboot system via logind: Interactive authentication required.
    Failed to start reboot.target: Interactive authentication required.
   See system logs and 'systemctl status reboot.target' for details.
    ```
1. Without `hideProcessInformation`, the machine would reboot correctly.

## Technical details

* System: 16.09.1149.e360c72 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1149.e360c72"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20948

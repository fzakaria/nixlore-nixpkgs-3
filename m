From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Creating new user during installation via configuration.nix can't log in after installation
Date: Fri, 08 Feb 2019 00:56:01 +0000
Message-ID: <55424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55424
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't login to my user after installing Nixos.
user has a password already set, even though it was not specified. Only way to fix this is to login as root and use `passwd myusername`.

### Steps to reproduce

Edit `/mnt/etc/nixos/configuration.nix`.
Uncomment section for adding a user. (I also uncommented section for booting KDE at start).
Change username to what you want.
Install NixOS.
Boot NixOS.
Can't login with username. It already has a password.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55424

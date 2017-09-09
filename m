From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd user services are not reloaded on nix-rebuild
Date: Sat, 09 Sep 2017 10:43:21 +0000
Message-ID: <29146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29146
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I manage a couple of user services using `systemd.user.services` configuration variable. Turns out, I need to manually issue `systemctl --user daemon-reload` after successful `nixos-rebuild switch` in order to apply changes I made to my services.

## Technical details

* System: nixos-17.09
* Nix version:1.11.14

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29146

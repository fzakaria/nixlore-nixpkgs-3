From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing network-manager.service systemd unit
Date: Thu, 19 May 2016 07:15:11 +0000
Message-ID: <15552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15552
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I upgraded NixOS recently, and NetworkManager no longer starts. It seems the network-manager.service unit has gone missing somehow, so nothing triggers to start NetworkManager.

16.09pre82105.7465bcd was a version which worked correctly.
16.09pre83796.d541e0d fails with the same configuration.nix file.

I've traced it down to the `/run/current-version/etc/systemd/system/network-manager.service` symlink disappearing between the versions, even though the NetworkManager package is still installed.
## Technical details

(run `nix-env --version`)
- Nix version: 1.11.2
- Nixpkgs version: from NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15552

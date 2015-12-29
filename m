From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Basic Declaritive Network Configuration in wpa_supplicant Service
Date: Tue, 29 Dec 2015 11:01:15 +0000
Message-ID: <12015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12015
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove obsolete option networking.WLANInterface, it has been obsolete for years (according to `git blame`)
- refactored to `systemd.services`
- removed `preStart` in the service which created `/etc/wpa_supplicant.conf` if it didn't exist and `userControlled` was turned on, the code is added to the declarative `wpa_supplicant.conf` if used, but does not change existing setups.
- added basic declarative networks specification currently only supporting open wifi networks and simple PSK authentication

This is backward compatible to current configuration by defaulting to using `/etc/wpa_supplicant.conf` if `networking.wireless.networks` is empty.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12015
base-commit: 6da327b43367ec13eb21d06f7595856b5c54c363

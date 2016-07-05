From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-music 3.20 fails to load plugins
Date: Tue, 05 Jul 2016 12:51:30 +0000
Message-ID: <16729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16729
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When launching gnome-music from a terminal, an error message is displayed:

> `grl-registry.c:1255: Could not open directory '/nix/store/mzq7732z6by6a729634sjkl0w5prdz7z-grilo-0.3.0/lib/grilo-0.3': Error opening directory`
> `14:47:17 ERROR   Failed to load plugins`

indeed, there is no directory `grilo-0.3` there, but I have the impression the library files should be searched in `/nix/store/rxzgpy3k2z8crp34ykk9d7p8bprcsh0z-grilo-plugins-0.3.1/lib/grilo-0.3` instead (please note the derivation name `grilo` vs. `grilo-plugins`).
## Technical details
- System: nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16729

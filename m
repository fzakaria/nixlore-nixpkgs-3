From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/73] Gnome 3.12
Date: Mon, 19 May 2014 20:23:52 +0000
Message-ID: <2694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2694
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated gnome to 3.12 (in only 24 hours, awesome). I'm probably going to merge tomorrow if you don't see any problem at a first glance.
Noteworthy changes:
1. Moved gnome-3/\* to gnome-3/3.10, and created gnome-3/3.12
2. New scope `pkgs.gnome3_12`.
3. New packages (not updates): cogl_1_18, clutter_1_18, upower_99, appdata-tools, spidermonkey_24.
4. Allow upower service to specify which upower package to use, gnome 3.12 will enforce upower 0.99.
5. Updates that should not break: geoclue 2.0.0 -> 2.1.8, json-glib 0.16.0 -> 1.0.0
6. New `environment.gnome3.packageSet` nixos option for specifying which gnome3 to use, e.g. `pkgs.gnome3_12`.
7. We are enforcing python3Packages = python33Packages due to #2693 and in general because python 3.3 is more stable for now.
8. Disabled gnome-terminal runtime migration from gconf to dconf, to drop the only gconf dependency.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2694
base-commit: 139608dd34414ae63e6679d34436588029d463b0

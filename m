From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: stop pinning metadata.json
Date: Sat, 12 Dec 2026 21:02:39 +0000
Message-ID: <601536.patch.60a2837e2281@nixpkgs.nixlore.dev>
In-Reply-To: <601536@nixpkgs.nixlore.dev>
References: <601536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601536/commits/60a2837e2281d78e3148d9dfe5a55f0de4aa779b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extensions.json used to pin each extension version's metadata.json
because extensions.gnome.org would rewrite the contents of the
metadata.json file over time. That has since been fixed [1], so now we
don't need to worry about an extension's hash changing between updates.

Remove the pinning of metadata.json contents in extensions.json.

[1]: https://gitlab.gnome.org/Infrastructure/extensions-web/-/issues/137

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../gnome/extensions/buildGnomeExtension.nix  |   10 -
 pkgs/desktops/gnome/extensions/default.nix    |    2 +-
 .../desktops/gnome/extensions/extensions.json | 7124 ++++++++---------
 .../gnome/extensions/update-extensions.py     |   35 +-
 4 files changed, 3571 insertions(+), 3600 deletions(-)

[nixlore: this patch is 4451436 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/60a2837e2281d78e3148d9dfe5a55f0de4aa779b.patch

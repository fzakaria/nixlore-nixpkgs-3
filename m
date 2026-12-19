From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pango: fix two security issues
Date: Sat, 19 Dec 2026 14:10:34 +0000
Message-ID: <604669.patch.ff16be2984af@nixpkgs.nixlore.dev>
In-Reply-To: <604669@nixpkgs.nixlore.dev>
References: <604669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604669/commits/ff16be2984af4274799b9cfd1be030640d7ae5c0
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pango/-/work_items/901
https://gitlab.gnome.org/GNOME/pango/-/work_items/902

No CVEs have been assigned for these security issues (yet, I hope).

Not-cherry-picked-because: Unstable and 26.11 use pango 1.58 / GNOME 51
---
 pkgs/by-name/pa/pango/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index e05febccd593..c69776956ca5 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   cairo,
   harfbuzz,
@@ -43,6 +44,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5l1tEXCA3Drut9i0s7UY9zg6oubPziMRfGI81iR2TC8=";
   };
 
+  patches = [
+    # Security issue: https://gitlab.gnome.org/GNOME/pango/-/work_items/901
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/pango/-/commit/25f693e31db033e7db3dc98206af016dfbafd383.patch";
+      hash = "sha256-gokdkZU1CJ8i03KlBJXrafPyw8C1faaoJ3EZ0e5vzIU=";
+    })
+    # Security issue: https://gitlab.gnome.org/GNOME/pango/-/work_items/902
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/pango/-/commit/8aa2f8e92142841049f2b6a25f583674db119719.patch";
+      hash = "sha256-xyQ7Nrs9aOuMTOLHm83aZXbJMP0gclc8gh0mOJBZTps=";
+    })
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];

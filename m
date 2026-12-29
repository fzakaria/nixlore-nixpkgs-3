From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidndkPkgs_28: drop
Date: Tue, 29 Dec 2026 21:09:31 +0000
Message-ID: <609120.patch.e2953be97d60@nixpkgs.nixlore.dev>
In-Reply-To: <609120@nixpkgs.nixlore.dev>
References: <609120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609120/commits/e2953be97d6013ed2659a6d7121fdc87e72d1060
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is EOL since the release of ndk r30 on 2026-09-08. it also depends
on llvm 19, which we aim to remove in time for the 27.05 release.
---
 pkgs/development/androidndk-pkgs/default.nix | 1 -
 pkgs/top-level/aliases.nix                   | 1 +
 pkgs/top-level/all-packages.nix              | 1 -
 3 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
index ede612e41d54..21d2256f8b95 100644
--- a/pkgs/development/androidndk-pkgs/default.nix
+++ b/pkgs/development/androidndk-pkgs/default.nix
@@ -53,7 +53,6 @@ let
 in
 
 lib.recurseIntoAttrs {
-  "28" = makeNdkPkgs "28.0.13004108" "19.0.0";
   "29" = makeNdkPkgs "29.0.14206865" "21.0.0";
   "30" = makeNdkPkgs "30.0.16248370" "21.0.0";
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d4de6527c58f..abec04ba8776 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -316,6 +316,7 @@ mapAliases {
   androidndkPkgs_25 = throw "androidndkPkgs_25 has been removed, as it is EOL"; # Added 2025-08-09
   androidndkPkgs_26 = throw "androidndkPkgs_26 has been removed, as it is EOL"; # Added 2025-08-09
   androidndkPkgs_27 = throw "androidndkPkgs_27 has been removed, as it is EOL"; # Added 2026-11-20
+  androidndkPkgs_28 = throw "androidndkPkgs_28 has been removed, as it is EOL"; # Added 2026-12-29
   andromeda-gtk-theme = throw "'andromeda-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   anew = throw "'anew' has been removed, as it has been unmaintained upstream since March 2022"; # Added 2026-01-01
   animdl = throw "'animdl' has been removed as it was unmaintained upstream since June 2024 and its scraper providers no longer work"; # Added 2026-08-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81d525f61952..cddac4debbd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1294,7 +1294,6 @@ with pkgs;
   androidenv = callPackage ../development/mobile/androidenv { };
 
   androidndkPkgs = androidndkPkgs_30;
-  androidndkPkgs_28 = (callPackage ../development/androidndk-pkgs { })."28";
   androidndkPkgs_29 = (callPackage ../development/androidndk-pkgs { })."29";
   androidndkPkgs_30 = (callPackage ../development/androidndk-pkgs { })."30";
 

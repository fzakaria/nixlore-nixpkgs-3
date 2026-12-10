From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] orca: 51.1 -> 51.2
Date: Thu, 10 Dec 2026 21:53:22 +0000
Message-ID: <600515.patch.2a76f11221af@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/2a76f11221af42e1b50f45e40d2e79f3fa822d6e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215322.GHu9A84j5RQY4_bQ4kanYQG4yvSqRxvUgsZUeexcLs8@z>

https://gitlab.gnome.org/GNOME/orca/-/compare/51.1...51.2
---
 pkgs/by-name/or/orca/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 007a9676d271..af515751738f 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   pkg-config,
   fetchurl,
+  fetchpatch,
   meson,
   ninja,
   wrapGAppsHook3,
@@ -34,13 +35,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "orca";
-  version = "51.1";
+  version = "51.2";
 
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://gnome/sources/orca/${lib.versions.major finalAttrs.version}/orca-${finalAttrs.version}.tar.xz";
-    hash = "sha256-IoKTlEdOn95/3UawOpjJqY61lRBrIftxr9vi+CQ2B3s=";
+    hash = "sha256-UFHISiiS2A3th2QE27cSt9v3uSdu5W/t/99m30Dw4tI=";
   };
 
   patches = [
@@ -48,6 +49,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       pgrep = "${procps}/bin/pgrep";
       xkbcomp = "${xkbcomp}/bin/xkbcomp";
     })
+    # Fix extension import unit test
+    # Upstream MR: https://gitlab.gnome.org/GNOME/orca/-/merge_requests/312
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/orca/-/commit/23c5eb3681891929aedb2aacc7ccded0cd31917e.patch";
+      hash = "sha256-0xZU3jtCy6I1lWiRkJfBmyE+LgDIpxAWs2DUI/J3vmw=";
+    })
   ];
 
   cargoRoot = "subprojects/mathcat-py";

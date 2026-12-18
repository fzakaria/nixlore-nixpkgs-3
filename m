From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/92] bookstack: 26.09.3 -> 26.12.1
Date: Fri, 18 Dec 2026 20:43:48 +0000
Message-ID: <604396.patch.34db9139435b@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/34db9139435b532f323957e989b92aeb986e417b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also changed upstream to codeberg as that is the canonical home of
bookstack now

(cherry picked from commit da55296ae70ab198c71d4c685e92f903cd642c28)
---
 pkgs/by-name/bo/bookstack/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bo/bookstack/package.nix b/pkgs/by-name/bo/bookstack/package.nix
index 6f62809203fe..1f90ddce7357 100644
--- a/pkgs/by-name/bo/bookstack/package.nix
+++ b/pkgs/by-name/bo/bookstack/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   php83,
   nixosTests,
   dataDir ? "/var/lib/bookstack",
@@ -8,16 +8,16 @@
 
 php83.buildComposerProject2 (finalAttrs: {
   pname = "bookstack";
-  version = "26.09.3";
+  version = "26.12.1";
 
-  src = fetchFromGitHub {
-    owner = "bookstackapp";
+  src = fetchFromCodeberg {
+    owner = "bookstack";
     repo = "bookstack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0N0OffidXzeo2fFfD+ASkFjNa6zJhOSfbUG48aFmNdo=";
+    hash = "sha256-H/KuZ8wqrvrtdHprCHTj+PP1QhaXJInXBLBeFoTRoPg=";
   };
 
-  vendorHash = "sha256-3e9vgJVRS6Zjrd+xPIMwz+kvgGaHfcL57M2fz4F7y4U=";
+  vendorHash = "sha256-6e76zkmAlSsk0w8PqUNorFUeXsjCu0Q4XPEDKDrTdTI=";
 
   passthru = {
     phpPackage = php83;

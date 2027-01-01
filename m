From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambuddy: 1.4.0 -> 1.4.1
Date: Fri, 01 Jan 2027 08:07:27 +0000
Message-ID: <610078.patch.f28f015a9120@nixpkgs.nixlore.dev>
In-Reply-To: <610078@nixpkgs.nixlore.dev>
References: <610078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610078/commits/f28f015a91205fde21f7f2ce7c71b7b5f3551368
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambuddy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
index 4928b3917074..9a97e13cca33 100644
--- a/pkgs/by-name/ba/bambuddy/package.nix
+++ b/pkgs/by-name/ba/bambuddy/package.nix
@@ -56,13 +56,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bambuddy";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "maziggy";
     repo = "bambuddy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sk46AlvpnQDAR7QAMXeERr5T16JIXblSPK4DsNRHPUs=";
+    hash = "sha256-TKWUUCWB9xyLIS4j0Ky0AeyyO8POScMmX+dIA9YM0x0=";
   };
 
   strictDeps = true;
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
 
     sourceRoot = "${finalAttrs.src.name}/frontend";
-    npmDepsHash = "sha256-+axLBxcAx1mNzk6yN60SFyGEJR+VdFyXI7qWLRImojw=";
+    npmDepsHash = "sha256-+8Vtk8erOPzmKPqyyC5zjx1HS4O6drvZsjwZ5OK+qIU=";
 
     preBuild = "chmod -R u+w ../static";
 

From: "mhdask" <mads.d@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambuddy: 1.3.2 -> 1.4.0
Date: Fri, 18 Dec 2026 17:14:46 +0000
Message-ID: <604312.patch.9c394ef22594@nixpkgs.nixlore.dev>
In-Reply-To: <604312@nixpkgs.nixlore.dev>
References: <604312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604312/commits/9c394ef225944a46256b33d78bcc736180957374
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambuddy/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
index 0947192fcd66..4928b3917074 100644
--- a/pkgs/by-name/ba/bambuddy/package.nix
+++ b/pkgs/by-name/ba/bambuddy/package.nix
@@ -28,6 +28,8 @@ let
     ldap3
     lxml
     matplotlib
+    mcp
+    mcp-types
     networkx
     numpy
     opencv4
@@ -54,13 +56,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bambuddy";
-  version = "1.3.2";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "maziggy";
     repo = "bambuddy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e+/9EWQ1Peba2a7epk99rAKeN7u9jDrr2ArVvZ/aHek=";
+    hash = "sha256-sk46AlvpnQDAR7QAMXeERr5T16JIXblSPK4DsNRHPUs=";
   };
 
   strictDeps = true;
@@ -73,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
 
     sourceRoot = "${finalAttrs.src.name}/frontend";
-    npmDepsHash = "sha256-0/3Bmhp7HQrI9SxXIfm+bVVw12/GczymFeR1vsNJlQU=";
+    npmDepsHash = "sha256-+axLBxcAx1mNzk6yN60SFyGEJR+VdFyXI7qWLRImojw=";
 
     preBuild = "chmod -R u+w ../static";
 

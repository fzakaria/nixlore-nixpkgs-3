From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: link Cargo.lock from finalAttrs
Date: Sun, 27 Dec 2026 11:07:15 +0000
Message-ID: <608000.patch.6365de1a93d7@nixpkgs.nixlore.dev>
In-Reply-To: <608000@nixpkgs.nixlore.dev>
References: <608000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608000/commits/6365de1a93d7d692428b789c1f9fd860581c75a1
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kclvm_cli/package.nix                     | 2 +-
 pkgs/by-name/pn/pngquant/package.nix                      | 2 +-
 pkgs/by-name/pr/prjoxide/package.nix                      | 2 +-
 pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kc/kclvm_cli/package.nix b/pkgs/by-name/kc/kclvm_cli/package.nix
index efdfec3b9cee..a09dee7a8421 100644
--- a/pkgs/by-name/kc/kclvm_cli/package.nix
+++ b/pkgs/by-name/kc/kclvm_cli/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   buildInputs = [
diff --git a/pkgs/by-name/pn/pngquant/package.nix b/pkgs/by-name/pn/pngquant/package.nix
index 27d4337fff8d..3b39949f25d1 100644
--- a/pkgs/by-name/pn/pngquant/package.nix
+++ b/pkgs/by-name/pn/pngquant/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/pr/prjoxide/package.nix b/pkgs/by-name/pr/prjoxide/package.nix
index a2d5ffd62681..0fc656457b90 100644
--- a/pkgs/by-name/pr/prjoxide/package.nix
+++ b/pkgs/by-name/pr/prjoxide/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   # The cargo build fails during the check phase due to not
diff --git a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
index 19a56810cdd2..7cc399d2b8e7 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
@@ -24,7 +24,7 @@ buildPgrxExtension (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   cargoPgrxFlags = [

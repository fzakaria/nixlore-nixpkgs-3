From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gfs2-utils: switch source to gitlab
Date: Tue, 15 Dec 2026 17:12:06 +0000
Message-ID: <602860.patch.f946af6910a5@nixpkgs.nixlore.dev>
In-Reply-To: <602860@nixpkgs.nixlore.dev>
References: <602860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602860/commits/f946af6910a5c595568c48829a58271ea3695dfe
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfs2-utils/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gf/gfs2-utils/package.nix b/pkgs/by-name/gf/gfs2-utils/package.nix
index 097d55637b93..3dd55681ae62 100644
--- a/pkgs/by-name/gf/gfs2-utils/package.nix
+++ b/pkgs/by-name/gf/gfs2-utils/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   autoreconfHook,
   bison,
   flex,
@@ -18,9 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gfs2-utils";
   version = "3.6.1";
 
-  src = fetchurl {
-    url = "https://pagure.io/gfs2-utils/archive/${finalAttrs.version}/gfs2-utils-${finalAttrs.version}.tar.gz";
-    hash = "sha256-VxvjRwPeWiImeJsSV7IJFrH0AvqD+IPgt22u9Gbqk4I=";
+  src = fetchFromGitLab {
+    owner = "linux-gfs2";
+    repo = "gfs2-utils";
+    tag = finalAttrs.version;
+    hash = "sha256-sT7rds98fY2oTH6vFB8NwY8n5H022uQdyvJ6ppppdCg=";
   };
 
   outputs = [
@@ -51,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
-    homepage = "https://pagure.io/gfs2-utils";
+    homepage = "https://gitlab.com/linux-gfs2/gfs2-utils";
     description = "Tools for creating, checking and working with gfs2 filesystems";
     maintainers = with lib.maintainers; [ qyliss ];
     license = [

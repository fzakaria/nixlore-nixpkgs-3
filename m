From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helixnotes: 1.3.7 -> 1.3.9
Date: Tue, 15 Dec 2026 02:21:03 +0000
Message-ID: <602609.patch.faa55d7e67b1@nixpkgs.nixlore.dev>
In-Reply-To: <602609@nixpkgs.nixlore.dev>
References: <602609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602609/commits/faa55d7e67b1c3654f4fb2aadf0c3bd75c5ca7be
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helixnotes/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/helixnotes/package.nix b/pkgs/by-name/he/helixnotes/package.nix
index 1d178eceeee5..d07a35c51e7a 100644
--- a/pkgs/by-name/he/helixnotes/package.nix
+++ b/pkgs/by-name/he/helixnotes/package.nix
@@ -18,23 +18,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "helixnotes";
-  version = "1.3.7";
+  version = "1.3.9";
   __structuredAttrs = true;
 
   src = fetchFromGitLab {
     owner = "ArkHost";
     repo = "HelixNotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-maJjuPpSCp8hML4tp5bQSFkTfzOQa7E11zlOw24wwyU=";
+    hash = "sha256-phhxkCJ/ChzDiclSW/opo8pzP3nKx3Z2Y67brffF6Lk=";
   };
 
-  cargoHash = "sha256-DoXtVS5mhPg8s+MJ5Uw3Ap9dgwqaOGX/WE96l2IzD58=";
+  cargoHash = "sha256-lq7TXsKlhqwfh6q3sWk64aHY4bXmOSTDx0mop7tb7c4=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-tBJIrILdromYkF19aQSChW0ZhBbK32GMQPleWVy1PuY=";
+    hash = "sha256-nYNQNGP83dDW7+Agt/EtbxvfgSGtUEDDrhIniUHoDDk=";
   };
 
   nativeBuildInputs = [

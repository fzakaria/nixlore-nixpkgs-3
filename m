From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/47] syft: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:56 +0000
Message-ID: <606552.patch.7ab44c1f4352@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/7ab44c1f4352fc4b85bee719999f96886dd10295
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syft/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syft/package.nix b/pkgs/by-name/sy/syft/package.nix
index a46e6b46498c..62f910da6510 100644
--- a/pkgs/by-name/sy/syft/package.nix
+++ b/pkgs/by-name/sy/syft/package.nix
@@ -50,8 +50,8 @@ buildGoModule (finalAttrs: {
   '';
 
   preBuild = ''
-    ldflags+=" -X main.gitCommit=$(cat COMMIT)"
-    ldflags+=" -X main.buildDate=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X main.gitCommit=$(cat COMMIT)")
+    ldflags+=("-X main.buildDate=$(cat SOURCE_DATE_EPOCH)")
   '';
 
   # tests require a running docker instance
@@ -74,6 +74,8 @@ buildGoModule (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "CLI tool and library for generating a Software Bill of Materials from container images and filesystems";
     homepage = "https://github.com/anchore/syft";

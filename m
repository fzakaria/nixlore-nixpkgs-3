From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/47] seaweedfs: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:53 +0000
Message-ID: <606552.patch.b9df66f2d7e8@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/b9df66f2d7e8aa974882095a801f3e57244ec2ec
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index d1937e294b00..a6fd75b1d257 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
   };
 
   preBuild = ''
-    ldflags+=" -X \"github.com/seaweedfs/seaweedfs/weed/util/version.COMMIT=$(<COMMIT)\""
+    ldflags+=("-X \"github.com/seaweedfs/seaweedfs/weed/util/version.COMMIT=$(<COMMIT)\"")
   '';
 
   # Tests frequently break (mostly because of sandboxing) and keeping track of
@@ -84,6 +84,8 @@ buildGoModule (finalAttrs: {
     ${lib.getExe nix-update} --version=skip --no-src seaweedfs-vector
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Simple and highly scalable distributed file system";
     longDescription = ''

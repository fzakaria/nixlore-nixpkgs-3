From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dgraph: 25.5.1 -> 25.5.2
Date: Sat, 26 Dec 2026 20:31:38 +0000
Message-ID: <607758.patch.91b665f8eda7@nixpkgs.nixlore.dev>
In-Reply-To: <607758@nixpkgs.nixlore.dev>
References: <607758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607758/commits/91b665f8eda762adbc0cab779750b69eeb36d903
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security release fixing CVE-2026-142181 (GHSA-m7xp-v95r-w286).
Drop the knownVulnerabilities marker.

Assisted-by: Devin SWE2.1
---
 pkgs/by-name/dg/dgraph/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dg/dgraph/package.nix b/pkgs/by-name/dg/dgraph/package.nix
index 38d4d4eb78b1..3a639b9fecc2 100644
--- a/pkgs/by-name/dg/dgraph/package.nix
+++ b/pkgs/by-name/dg/dgraph/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dgraph";
-  version = "25.5.1";
+  version = "25.5.2";
 
   src = fetchFromGitHub {
     owner = "dgraph-io";
     repo = "dgraph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jkvzO+9MVEPx49rfS+4exGvNHmuj1rNeIh3RsBbR+9w=";
+    hash = "sha256-udv/DBvaoDHf1pofyx5Jt+8z089BNMeRKserbeE55zk=";
   };
 
   vendorHash = "sha256-AwiUJAPQq8xF6Z+3l2XrVPX2Fgdeyn12yiDxDYfteqI=";
@@ -58,10 +58,5 @@ buildGoModule (finalAttrs: {
     # Apache 2.0 because we use only build "oss"
     license = lib.licenses.asl20;
     mainProgram = "dgraph";
-
-    knownVulnerabilities = [
-      # https://github.com/nixos/nixpkgs/issues/599312
-      "CVE-2026-142181"
-    ];
   };
 })

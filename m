From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vinegar: run go test in checkPhase
Date: Tue, 15 Dec 2026 17:44:16 +0000
Message-ID: <602877.patch.857c98157f06@nixpkgs.nixlore.dev>
In-Reply-To: <602877@nixpkgs.nixlore.dev>
References: <602877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602877/commits/857c98157f0677608389aaf31809db642ec9596c
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 4c4686cda0a5..b7040d777b4f 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -140,17 +140,13 @@ buildGoModule (finalAttrs: {
     runHook postBuild
   '';
 
-  # Add getGoDirs to checkPhase since it is not being provided by the buildPhase
-  preCheck = ''
-    getGoDirs() {
-      local type;
-      type="$1"
-      if [ -n "$subPackages" ]; then
-        echo "$subPackages" | sed "s,\(^\| \),\1./,g"
-      else
-        find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique | grep -v "$exclude"
-      fi
-    }
+  # We don't have buildGoDir and $exclude due to the Makefile skipping the default Go build phase
+  checkPhase = ''
+    runHook preCheck
+
+    GOFLAGS=''${GOFLAGS//-trimpath/} go test ./...
+
+    runHook postCheck
   '';
 
   installPhase = ''

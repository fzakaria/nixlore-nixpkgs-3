From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/67] rocmPackages_10.rocdbgapi: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:06 +0000
Message-ID: <598757.patch.11324e340c2f@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/11324e340c2f6dea03cd2dc41c138f8d540c45a4
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130506.DZomI-AI8GCddn0q_76UztCkc8bBYrFrby3jSK_UhEE@z>

---
 pkgs/development/rocm-modules/10/default.nix        |  2 +-
 .../rocm-modules/10/rocdbgapi/default.nix           | 13 +++++++++----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 2658e7a88160..21250debbd9d 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -104,7 +104,7 @@ let
 
       #rocgdb = self.callPackage ./rocgdb { };
 
-      #rocdbgapi = self.callPackage ./rocdbgapi { };
+      rocdbgapi = self.callPackage ./rocdbgapi { };
 
       #rocr-debug-agent = self.callPackage ./rocr-debug-agent { };
 
diff --git a/pkgs/development/rocm-modules/10/rocdbgapi/default.nix b/pkgs/development/rocm-modules/10/rocdbgapi/default.nix
index 8cceaa35137b..f5c7cbfccb25 100644
--- a/pkgs/development/rocm-modules/10/rocdbgapi/default.nix
+++ b/pkgs/development/rocm-modules/10/rocdbgapi/default.nix
@@ -47,7 +47,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocdbgapi";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -60,10 +60,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "ROCdbgapi";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-KqvhwfIv8pbr8WbnfAKl71fg5yxbwYcpzZcGU9Htdkc=";
+    repo = "rocm-systems";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocdbgapi"
+      "shared"
+    ];
+    hash = "sha256-DUGIhEmGzYt5Rx324z8jkVXZ3LsyLCWek7Z0KVxCNTM=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocdbgapi";
 
   nativeBuildInputs = [
     cmake

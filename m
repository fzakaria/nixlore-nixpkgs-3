From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos named_tests: name ? "unnamed"
Date: Wed, 25 Jun 2014 11:01:55 +0000
Message-ID: <3078.patch.90a1c58651e4@nixpkgs.nixlore.dev>
In-Reply-To: <3078@nixpkgs.nixlore.dev>
References: <3078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3078/commits/90a1c58651e49618ac5c592f62d7ec1b05173a8e
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index b75d641a2394..063b9bf6c7af 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -68,11 +68,10 @@ rec {
 
 
   makeTest =
-    { testScript, makeCoverageReport ? false, ... } @ t:
+    { testScript, makeCoverageReport ? false, name ? "unnamed", ... } @ t:
 
     let
-      testName = t.name or "unnamed";
-      testDriverName = "nixos-test-driver-${testName}";
+      testDriverName = "nixos-test-driver-${name}";
 
       nodes = buildVirtualNetwork (
         t.nodes or (if t ? machine then { machine = t.machine; } else { }));
@@ -94,7 +93,7 @@ rec {
         { buildInputs = [ makeWrapper];
           testScript = testScript';
           preferLocalBuild = true;
-          inherit testName;
+          testName = name;
         }
         ''
           mkdir -p $out/bin

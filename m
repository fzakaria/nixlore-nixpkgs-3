From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nicer var interpolation
Date: Wed, 25 Jun 2014 11:01:54 +0000
Message-ID: <3078.patch.0c7026b3da81@nixpkgs.nixlore.dev>
In-Reply-To: <3078@nixpkgs.nixlore.dev>
References: <3078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3078/commits/0c7026b3da81d6e5fbba8787d5abcf6bc043f9ef
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index effc15e56bf4..b75d641a2394 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -37,7 +37,7 @@ rec {
   # `driver' is the script that runs the network.
   runTests = driver:
     stdenv.mkDerivation {
-      name = "vm-test-run" + "-" + driver.testName;
+      name = "vm-test-run-${driver.testName}";
 
       requiredSystemFeatures = [ "kvm" "nixos-test" ];
 
@@ -72,7 +72,7 @@ rec {
 
     let
       testName = t.name or "unnamed";
-      testDriverName = "nixos-test-driver" + "-" + testName;
+      testDriverName = "nixos-test-driver-${testName}";
 
       nodes = buildVirtualNetwork (
         t.nodes or (if t ? machine then { machine = t.machine; } else { }));

From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] named tests
Date: Wed, 25 Jun 2014 11:01:53 +0000
Message-ID: <3078.patch.4f6ab24a25aa@nixpkgs.nixlore.dev>
In-Reply-To: <3078@nixpkgs.nixlore.dev>
References: <3078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3078/commits/4f6ab24a25aa9e6ad6334e72b7e31822abb1e096
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index 942a2158b15f..effc15e56bf4 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -37,7 +37,7 @@ rec {
   # `driver' is the script that runs the network.
   runTests = driver:
     stdenv.mkDerivation {
-      name = "vm-test-run";
+      name = "vm-test-run" + "-" + driver.testName;
 
       requiredSystemFeatures = [ "kvm" "nixos-test" ];
 
@@ -71,6 +71,8 @@ rec {
     { testScript, makeCoverageReport ? false, ... } @ t:
 
     let
+      testName = t.name or "unnamed";
+      testDriverName = "nixos-test-driver" + "-" + testName;
 
       nodes = buildVirtualNetwork (
         t.nodes or (if t ? machine then { machine = t.machine; } else { }));
@@ -88,10 +90,11 @@ rec {
       # Generate onvenience wrappers for running the test driver
       # interactively with the specified network, and for starting the
       # VMs from the command line.
-      driver = runCommand "nixos-test-driver"
+      driver = runCommand testDriverName
         { buildInputs = [ makeWrapper];
           testScript = testScript';
           preferLocalBuild = true;
+          inherit testName;
         }
         ''
           mkdir -p $out/bin

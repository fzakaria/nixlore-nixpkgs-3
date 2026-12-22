From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcc: 0.320.0 -> 0.321.1
Date: Tue, 22 Dec 2026 23:35:28 +0000
Message-ID: <606206.patch.0b56f5efbe68@nixpkgs.nixlore.dev>
In-Reply-To: <606206@nixpkgs.nixlore.dev>
References: <606206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606206/commits/0b56f5efbe68411e0b4b442f3b76abf247159a65
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222233528.Ar7s96dO_x4idRAEpMhnJa1412wSDm_ceZKzMxNB-iY@z>

https://github.com/evcc-io/evcc/releases/tag/0.321.0
https://github.com/evcc-io/evcc/releases/tag/0.321.1
---
 pkgs/by-name/ev/evcc/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ev/evcc/package.nix b/pkgs/by-name/ev/evcc/package.nix
index 1fb22ed839b8..4c99918ef5e5 100644
--- a/pkgs/by-name/ev/evcc/package.nix
+++ b/pkgs/by-name/ev/evcc/package.nix
@@ -17,16 +17,16 @@
 }:
 
 let
-  version = "0.320.0";
+  version = "0.321.1";
 
   src = fetchFromGitHub {
     owner = "evcc-io";
     repo = "evcc";
     tag = version;
-    hash = "sha256-CMdAr0v+HKsjiM+PDIvjGNuPrd0+cmCNfx8XC3mZPao=";
+    hash = "sha256-Pgb6x+j3yMR2MUtem30yhjtt3lXObMqcyrFpt0ezj7U=";
   };
 
-  vendorHash = "sha256-7gaXQJFZZ69BMR7jn37EcZcQrkP+StJ2z3iJSBdJXno=";
+  vendorHash = "sha256-GvL+13/0TotffEDi+iD5o8An9VzKeNvjpcdLLlhaxTE=";
 
   commonMeta = {
     license = lib.licenses.mit;
@@ -40,7 +40,7 @@ buildGo127Module rec {
 
   npmDeps = fetchNpmDeps {
     inherit src;
-    hash = "sha256-GmPcs4n3NscQNVjaoBuJbnPtN1reimJcvafqj/MzbN8=";
+    hash = "sha256-KyvXfTpaM3627ALhT0tHKuSR/pirXNK7HMB2zx3N9Xs=";
   };
 
   nativeBuildInputs = [
@@ -92,6 +92,9 @@ buildGo127Module rec {
         # network access: mdns fails to start Avahi provider
         "TestControlBoxGridGuardHeartbeat"
         "TestEEBus"
+        "TestGridConnectionPoint"
+        "TestHems_ConnectedKeepsConnection"
+        "TestHems_NeverConnectedKeepsTrust"
         "TestShipPairing"
       ];
     in

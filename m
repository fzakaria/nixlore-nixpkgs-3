From: "Malpiszonekx4" <55206564+Malpiszonekx4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kilo: 7.8.40 -> 7.10.0
Date: Mon, 14 Dec 2026 18:13:29 +0000
Message-ID: <602420.patch.aec6bb0108b9@nixpkgs.nixlore.dev>
In-Reply-To: <602420@nixpkgs.nixlore.dev>
References: <602420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602420/commits/aec6bb0108b9ec3f2f636b49966aed9b2c424666
X-GitHub-Login: Malpiszonekx4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kilo/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kilo/package.nix b/pkgs/by-name/ki/kilo/package.nix
index 402feefc725f..88aa8fad1cb7 100644
--- a/pkgs/by-name/ki/kilo/package.nix
+++ b/pkgs/by-name/ki/kilo/package.nix
@@ -17,13 +17,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kilo";
-  version = "7.8.40";
+  version = "7.10.0";
 
   src = fetchFromGitHub {
     owner = "Kilo-Org";
     repo = "kilocode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qEnWdW77ZzZy/2O2R/bFQNKAuSN6j73zC7/Buq2PmqE=";
+    hash = "sha256-e54AEIlQOubCpM8tzWeK4TC40atpndCV4Lr3cJJXjg4=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -75,9 +75,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     outputHash =
       {
-        x86_64-linux = "sha256-hv/Rp3MI3qOedIc2sz1V6FjrO/74KZjmMPB4+EQyENE=";
-        aarch64-linux = "sha256-HFJXDhec+RA93+8rRFUXg79+OlIgWoUSRHGCcGIdHm8=";
-        aarch64-darwin = "sha256-UwpiZIGfxph83/01fZKIGFunilx8KpbfiKdAWS1QFmI=";
+        x86_64-linux = "sha256-8VO8xBLrR+vx1152DFjXY9zVOM1EH+O6AE7xngoyW0I=";
+        aarch64-linux = "sha256-cbUqWf07eULVjNpQQHvTh8yImH0Em8ipvirFVLa1GlA=";
+        aarch64-darwin = "sha256-9yX8Ozx45EFENgOEdR9bxEsVd/ClS86pHyvSqahNdfg=";
       }
       .${stdenvNoCC.hostPlatform.system}
         or (throw "unsupported system ${stdenvNoCC.hostPlatform.system}");

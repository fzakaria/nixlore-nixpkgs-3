From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.evtx: 0.18.0 -> 0.19.0
Date: Thu, 31 Dec 2026 11:30:10 +0000
Message-ID: <609790.patch.d7ee3992a920@nixpkgs.nixlore.dev>
In-Reply-To: <609790@nixpkgs.nixlore.dev>
References: <609790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609790/commits/d7ee3992a920e9a2f1d9388cad20795692221f64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evtx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/evtx/default.nix b/pkgs/development/python-modules/evtx/default.nix
index e448a12ab8d7..cfb0448565d8 100644
--- a/pkgs/development/python-modules/evtx/default.nix
+++ b/pkgs/development/python-modules/evtx/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "evtx";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "omerbenamram";
     repo = "pyevtx-rs";
     tag = finalAttrs.version;
-    hash = "sha256-MgDD3+54V78PVfMeJn0GC37hXQrwlA63eqPXtO07yUY=";
+    hash = "sha256-Hm0rfHbK4QvfeQP2SBYA0CxIFKrObkRQgaku+kLnbUc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Rhshj7GkWalrsSNByjTovcNQk6DJx7hxEsFFAijDEnE=";
+    hash = "sha256-KDwBu7eYzkGr7HQVomqR3ERQwzUTJ88Ze8e2hFux6xs=";
   };
 
   nativeBuildInputs = with rustPlatform; [

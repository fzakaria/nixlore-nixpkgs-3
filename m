From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safelz4: 0.2.1 -> 0.3.1
Date: Thu, 24 Dec 2026 11:59:30 +0000
Message-ID: <606881.patch.e304b08d1942@nixpkgs.nixlore.dev>
In-Reply-To: <606881@nixpkgs.nixlore.dev>
References: <606881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606881/commits/e304b08d1942382c6cac7aebb4b5169eb562be85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safelz4/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/safelz4/default.nix b/pkgs/development/python-modules/safelz4/default.nix
index 78e649db750c..75533c727daa 100644
--- a/pkgs/development/python-modules/safelz4/default.nix
+++ b/pkgs/development/python-modules/safelz4/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "safelz4";
-  version = "0.2.1";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LVivona";
     repo = "safelz4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nbvycbpt5TzwBZnbQT81savLprH9E0zq6eN3Qxi0/jI=";
+    hash = "sha256-JfwN2aLGRz3pytE2ha9WVL6ZoTA8vDASL3F+pCU8P9c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-lJeEdaeMSyG1egRbMPepPfVPI1dL7hZS2bObZ3Rhopw=";
+    hash = "sha256-tlx1P/Ks3TSCBqFniGaxS+jwql1IGJZneeNN6ycDSac=";
   };
 
   build-system = [

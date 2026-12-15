From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.verilogae: 24.0.2mob-unstable-2026-12-02 -> 24.0.3mob-unstable-2026-12-25
Date: Tue, 15 Dec 2026 19:11:31 +0000
Message-ID: <602911.patch.316ad77fc2c2@nixpkgs.nixlore.dev>
In-Reply-To: <602911@nixpkgs.nixlore.dev>
References: <602911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602911/commits/316ad77fc2c2e1931e22bd009bf753c081db4fff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/verilogae/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
index b94dc0a15dc2..8ae15d028e84 100644
--- a/pkgs/development/python-modules/verilogae/default.nix
+++ b/pkgs/development/python-modules/verilogae/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage.override { stdenv = llvmPackages.stdenv; } rec {
   pname = "verilogae";
-  version = "24.0.2mob-unstable-2026-12-02";
+  version = "24.0.3mob-unstable-2026-12-25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenVAF";
     repo = "OpenVAF-Reloaded";
-    rev = "de3a3905fcbe591dc413b42909b1010cb68b40ec";
-    hash = "sha256-GddwNLHpP5i9ftmObtutmw1/JvGjmyQtqRbPFHRfRtI=";
+    rev = "041cb45b75d133da936a995e08a3a5c29741a0f4";
+    hash = "sha256-LA2qzz7Vuk1h/beqnvpyiJ4TOG8PQnd4sNbEi/VGTPY=";
   };
 
   # upstream's ./configure is an LLVM auto-detection script, not autotools
@@ -41,7 +41,7 @@ buildPythonPackage.override { stdenv = llvmPackages.stdenv; } rec {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-V9dM3kWBSr1p5JS2W1E3trvGcSlxffK7rv4XK5ZMFaU=";
+    hash = "sha256-YTNeQygrwyyqawvqWUNKeHS4qX2HKoy36spVNSeDe0w=";
   };
 
   nativeBuildInputs = [

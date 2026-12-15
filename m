From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.verilogae: 24.0.2mob-unstable-2026-12-02 -> 24.0.2mob-unstable-2026-12-13
Date: Tue, 15 Dec 2026 19:11:31 +0000
Message-ID: <602911.patch.59e415319a79@nixpkgs.nixlore.dev>
In-Reply-To: <602911@nixpkgs.nixlore.dev>
References: <602911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602911/commits/59e415319a79a7d82a6d01c8543d1d06705908ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/verilogae/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
index b94dc0a15dc2..74592a4f4970 100644
--- a/pkgs/development/python-modules/verilogae/default.nix
+++ b/pkgs/development/python-modules/verilogae/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage.override { stdenv = llvmPackages.stdenv; } rec {
   pname = "verilogae";
-  version = "24.0.2mob-unstable-2026-12-02";
+  version = "24.0.2mob-unstable-2026-12-13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenVAF";
     repo = "OpenVAF-Reloaded";
-    rev = "de3a3905fcbe591dc413b42909b1010cb68b40ec";
-    hash = "sha256-GddwNLHpP5i9ftmObtutmw1/JvGjmyQtqRbPFHRfRtI=";
+    rev = "74ac5a660751a623898aa4d75299fe986c2be410";
+    hash = "sha256-z59+/9ISC2ebFoOJE5Jzn5zk7szKtYqN5eyFjtZHRuc=";
   };
 
   # upstream's ./configure is an LLVM auto-detection script, not autotools
@@ -41,7 +41,7 @@ buildPythonPackage.override { stdenv = llvmPackages.stdenv; } rec {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-V9dM3kWBSr1p5JS2W1E3trvGcSlxffK7rv4XK5ZMFaU=";
+    hash = "sha256-gh3n1o3m/upIFAVPVNZZaBbQyvztKhLDN9RIaSWcbGU=";
   };
 
   nativeBuildInputs = [

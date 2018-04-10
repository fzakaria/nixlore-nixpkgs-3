From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] disable a second libminc test
Date: Tue, 10 Apr 2018 00:34:37 +0000
Message-ID: <38664.patch.524b606f16ac@nixpkgs.nixlore.dev>
In-Reply-To: <38664@nixpkgs.nixlore.dev>
References: <38664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38664/commits/524b606f16ac59e1877e2e62994b7752c0b7206a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libminc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libminc/default.nix b/pkgs/development/libraries/libminc/default.nix
index 971741a019ca..704c73284ae1 100644
--- a/pkgs/development/libraries/libminc/default.nix
+++ b/pkgs/development/libraries/libminc/default.nix
@@ -25,7 +25,8 @@ stdenv.mkDerivation rec {
 
   checkPhase = ''
     export LD_LIBRARY_PATH="$(pwd)"  # see #22060
-    ctest -E ezminc_rw_test --output-on-failure   # ezminc_rw_test can't find libminc_io.so.5.2.0
+    ctest -E 'ezminc_rw_test|minc_conversion' --output-on-failure
+    # ezminc_rw_test can't find libminc_io.so.5.2.0; minc_conversion hits netcdf compilation issue
   '';
   doCheck = true;
 

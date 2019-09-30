From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf4: Disable some flaky tests
Date: Mon, 30 Sep 2019 19:29:45 +0000
Message-ID: <70080.patch.7d28ea3b9b83@nixpkgs.nixlore.dev>
In-Reply-To: <70080@nixpkgs.nixlore.dev>
References: <70080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70080/commits/7d28ea3b9b83e0f6a29f71b94601d2b5bf1c7420
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See e.g.: https://hydra.nixos.org/build/101377152
---
 pkgs/tools/misc/hdf4/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
index e765e9234745..6ac58ddcf051 100644
--- a/pkgs/tools/misc/hdf4/default.nix
+++ b/pkgs/tools/misc/hdf4/default.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation rec {
     export DYLD_LIBRARY_PATH=$(pwd)/bin
   '';
 
-  excludedTests = stdenv.lib.optionals stdenv.isDarwin [
+  excludedTests = [
+    "MFHDF_TEST-cdftest"
+    "MFHDF_TEST-cdftest-shared"
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [
     "MFHDF_TEST-hdftest"
     "MFHDF_TEST-hdftest-shared"
     "HDP-dumpsds-18"

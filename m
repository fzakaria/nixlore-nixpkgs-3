From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] python3Packages.ndcurves: update cmake / boost::python
Date: Fri, 11 Dec 2026 15:23:27 +0000
Message-ID: <600851.patch.489a3e237ba6@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/489a3e237ba6bb0b4392beb0adca898d7b19f5e2
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152327.6Z-BIARfUEKdXpBi7MWgL-qBc2kRf7zGQSBX-0CDg5I@z>

---
 pkgs/by-name/nd/ndcurves/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nd/ndcurves/package.nix b/pkgs/by-name/nd/ndcurves/package.nix
index d4bb2d67e682..e5d619362939 100644
--- a/pkgs/by-name/nd/ndcurves/package.nix
+++ b/pkgs/by-name/nd/ndcurves/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ [
       (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
       (lib.cmakeBool "CURVES_WITH_PINOCCHIO_SUPPORT" true)
+      (lib.cmakeFeature "CMAKE_POLICY_DEFAULT_CMP0167" "NEW") # dont use FindBoost.cmake
     ]
     ++ lib.optional stdenv.hostPlatform.isAarch64 (
       lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;'curves_tests|python-curves'"

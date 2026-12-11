From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] python3Packages.tsid: update cmake / boost::python
Date: Fri, 11 Dec 2026 15:23:30 +0000
Message-ID: <600851.patch.01e29ce72b2a@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/01e29ce72b2aef3874b3773dbe0b3c69473b85c0
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tsid/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tsid/default.nix b/pkgs/development/python-modules/tsid/default.nix
index 7fbf21fba188..4cf48712637e 100644
--- a/pkgs/development/python-modules/tsid/default.nix
+++ b/pkgs/development/python-modules/tsid/default.nix
@@ -18,6 +18,7 @@ toPythonModule (
     cmakeFlags = super.cmakeFlags ++ [
       (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
       (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" buildStandalone)
+      (lib.cmakeFeature "CMAKE_POLICY_DEFAULT_CMP0167" "NEW") # dont use FindBoost.cmake
     ];
 
     # those are used by CMake at configure/build time

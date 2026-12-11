From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] python3Packages.example-robot-data: update cmake / boost::python
Date: Fri, 11 Dec 2026 15:23:23 +0000
Message-ID: <600851.patch.31d1d8303449@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/31d1d83034498283291f01b18708857fc540e644
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152323.T94bTC2VdioVA6Hu_cVQqBXbF72YuGCvmAekZAvaqNY@z>

---
 pkgs/development/python-modules/example-robot-data/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/example-robot-data/default.nix b/pkgs/development/python-modules/example-robot-data/default.nix
index f8ba30e176e9..c54589f93bf6 100644
--- a/pkgs/development/python-modules/example-robot-data/default.nix
+++ b/pkgs/development/python-modules/example-robot-data/default.nix
@@ -18,6 +18,7 @@ toPythonModule (
     cmakeFlags = super.cmakeFlags ++ [
       (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
       (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" buildStandalone)
+      (lib.cmakeFeature "CMAKE_POLICY_DEFAULT_CMP0167" "NEW") # dont use FindBoost.cmake
     ];
 
     nativeBuildInputs = super.nativeBuildInputs ++ [

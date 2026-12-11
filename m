From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] python3Packages.mim-solvers: update cmake / boost::python
Date: Fri, 11 Dec 2026 15:23:24 +0000
Message-ID: <600851.patch.eedfb8989db4@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/eedfb8989db468af8dcfe8c6ca1f99d0b5d7bf15
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152324.k3odjmMqe7p7KnezrheSgaGpbgU-oOUNo8Gjw3q4szA@z>

---
 pkgs/development/python-modules/mim-solvers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mim-solvers/default.nix b/pkgs/development/python-modules/mim-solvers/default.nix
index ca90458c4476..c5e08fae2f78 100644
--- a/pkgs/development/python-modules/mim-solvers/default.nix
+++ b/pkgs/development/python-modules/mim-solvers/default.nix
@@ -29,6 +29,7 @@ toPythonModule (
     cmakeFlags = super.cmakeFlags ++ [
       (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
       (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" buildStandalone)
+      (lib.cmakeFeature "CMAKE_POLICY_DEFAULT_CMP0167" "NEW") # dont use FindBoost.cmake
     ];
 
     # this is used by CMake at configure/build time

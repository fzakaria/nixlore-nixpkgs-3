From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.hdmedians: init at 0.13
Date: Thu, 11 Oct 2018 01:24:38 +0000
Message-ID: <48190.patch.83e60a03a027@nixpkgs.nixlore.dev>
In-Reply-To: <48190@nixpkgs.nixlore.dev>
References: <48190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48190/commits/83e60a03a027c7c3e5ab9bba6dcb61c3d1073e7e
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hdmedians/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdmedians/default.nix b/pkgs/development/python-modules/hdmedians/default.nix
index 5dbf6215574a..76d5921487e7 100644
--- a/pkgs/development/python-modules/hdmedians/default.nix
+++ b/pkgs/development/python-modules/hdmedians/default.nix
@@ -15,8 +15,8 @@ buildPythonPackage rec {
     sha256 = "230f80e064d905c49a1941af1b7e806e2f22b3c9a90ad5c21fd17d72636ea277";
   };
 
-  buildInputs = [ cython ];
-  checkInputs = [ nose ];
+  # nose was specified in setup.py as a build dependency...
+  buildInputs = [ cython nose ];
   propagatedBuildInputs = [ numpy ];
 
   # cannot resolve path for packages in tests

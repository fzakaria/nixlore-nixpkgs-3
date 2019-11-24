From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.portalocker: fix build
Date: Sun, 24 Nov 2019 04:10:18 +0000
Message-ID: <74011.patch.3ba47957883c@nixpkgs.nixlore.dev>
In-Reply-To: <74011@nixpkgs.nixlore.dev>
References: <74011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74011/commits/3ba47957883cd00dba8c128cbb70a8a38dcd0e10
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/portalocker/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/portalocker/default.nix b/pkgs/development/python-modules/portalocker/default.nix
index 201d296b2239..b3b98b2b2ec1 100644
--- a/pkgs/development/python-modules/portalocker/default.nix
+++ b/pkgs/development/python-modules/portalocker/default.nix
@@ -28,13 +28,6 @@ buildPythonPackage rec {
     pytestpep8
   ];
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/WoLpH/portalocker/commit/7741925738c7e66ae9c4a0944a04b6a3088037d5.patch";
-      sha256 = "1g95rnfbnagkkk9qfzzd5346dl3clbgjnzr2wk09m0wphds7zd8z";
-    })
-  ];
-
   meta = with lib; {
     description = "A library to provide an easy API to file locking";
     homepage = https://github.com/WoLpH/portalocker;

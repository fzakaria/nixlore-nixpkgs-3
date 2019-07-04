From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.seekpath: mark as broken
Date: Thu, 04 Jul 2019 04:26:10 +0000
Message-ID: <64279.patch.b3e1e15bd0cc@nixpkgs.nixlore.dev>
In-Reply-To: <64279@nixpkgs.nixlore.dev>
References: <64279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64279/commits/b3e1e15bd0cc563330d38cd2b34517a1c3c34b73
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/seekpath/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index 5aa34a442059..ba27c942f36a 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -7,7 +7,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit pname version;
     sha256 = "b61dadba82acc0838402981b7944155adc092b114ca81f53f61b1d498a512e3a";
-  };  
+  };
 
   LC_ALL = "en_US.utf-8";
 
@@ -17,8 +17,9 @@ buildPythonPackage rec {
 
   meta = with stdenv.lib; {
     description = "A module to obtain and visualize band paths in the Brillouin zone of crystal structures.";
-    homepage = https://github.com/giovannipizzi/seekpath;
+    homepage = "https://github.com/giovannipizzi/seekpath";
     license = licenses.mit;
+    broken = true; # seekpath.test_paths_hpkot.TestPaths3D_HPKOT testMethod=test_oI2Y fails
     maintainers = with maintainers; [ psyanticy ];
   };
 }

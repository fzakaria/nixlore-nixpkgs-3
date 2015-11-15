From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python pycparser: 2.10 -> 2.14
Date: Sun, 15 Nov 2015 15:29:27 +0000
Message-ID: <11036.patch.b0f4a36b678d@nixpkgs.nixlore.dev>
In-Reply-To: <11036@nixpkgs.nixlore.dev>
References: <11036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11036/commits/b0f4a36b678d7ea05320c47bc17d1d1c074074ec
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9c9a6698f1d..91a6dec974a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2821,17 +2821,18 @@ let
   };
 
   pycparser = buildPythonPackage rec {
-    name = "pycparser-2.10";
+    name = "pycparser-${version}";
+    version = "2.14";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/p/pycparser/${name}.tar.gz";
-      md5 = "d87aed98c8a9f386aa56d365fe4d515f";
+      sha256 = "7959b4a74abdc27b312fed1c21e6caf9309ce0b29ea86b591fd2e99ecdf27f73";
     };
 
-    # ImportError: No module named test
-    doCheck = false;
-
     meta = {
+      description = "C parser in Python";
+      homepage = https://github.com/eliben/pycparser;
+      license = licenses.bsd3;
       maintainers = with maintainers; [ iElectric ];
     };
   };

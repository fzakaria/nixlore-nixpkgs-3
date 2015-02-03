From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] buildGoPackage: add $makeFlags to go install call
Date: Tue, 03 Feb 2015 17:16:52 +0000
Message-ID: <6119.patch.b3dd66dee17c@nixpkgs.nixlore.dev>
In-Reply-To: <6119@nixpkgs.nixlore.dev>
References: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119/commits/b3dd66dee17ce4b4ed50734a7cb633dcc4249ffb
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 6822af54dcd7..8259de05cf16 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -28,12 +28,12 @@ go.stdenv.mkDerivation ( args // {
 
     if [ -n "$subPackages" ] ; then
 	for p in $subPackages ; do
-            go install -p $NIX_BUILD_CORES -v $goPackagePath/$p
+            go install $makeFlags -p $NIX_BUILD_CORES -v $goPackagePath/$p
 	done
     else
 	find . -type d | while read d; do
             for i in $d/*.go; do
-                go install -p $NIX_BUILD_CORES -v $d
+                go install $makeFlags -p $NIX_BUILD_CORES -v $d
                 break
 	    done
 	done

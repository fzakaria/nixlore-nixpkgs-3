From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python blaze: update inputs and fix tests
Date: Mon, 14 Dec 2015 16:42:09 +0000
Message-ID: <11711.patch.556e968924fe@nixpkgs.nixlore.dev>
In-Reply-To: <11711@nixpkgs.nixlore.dev>
References: <11711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11711/commits/556e968924fee9ecc8751ea70a1a0bd7ac02a8f5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c787de88cbeb..7bc85683cf3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1695,19 +1695,28 @@ in modules // {
 
     buildInputs = with self; [ pytest ];
     propagatedBuildInputs = with self; [
-      numpy
-      pandas
-      datashape
-      odo
-      toolz
       cytoolz
+      datashape
+      flask
+      h5py
       multipledispatch
-      sqlalchemy9 # sqlalchemy8 should also work
-      psutil
       numba
-      h5py
+      numpy
+      odo
+      pandas
+      psutil
+      pymongo
+      pyyaml
+      requests2
+      sqlalchemy_1_0
+      tables
+      toolz
     ];
 
+    checkPhase = ''
+      py.test blaze/tests
+    '';
+
     meta = {
       homepage = https://github.com/ContinuumIO/blaze;
       description = "Allows Python users a familiar interface to query data living in other data storage systems";

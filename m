From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] awless: 0.0.13 -> 0.0.14
Date: Fri, 24 Feb 2017 23:14:15 +0000
Message-ID: <23158.patch.8e3d0b83234b@nixpkgs.nixlore.dev>
In-Reply-To: <23158@nixpkgs.nixlore.dev>
References: <23158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23158/commits/8e3d0b83234bf301f1eba7a6cb1517c8b2f02a7a
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/awless/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/virtualization/awless/default.nix b/pkgs/tools/virtualization/awless/default.nix
index afc45a2d5a75..549c830e8871 100644
--- a/pkgs/tools/virtualization/awless/default.nix
+++ b/pkgs/tools/virtualization/awless/default.nix
@@ -2,22 +2,21 @@
 
 buildGoPackage rec {
   name = "awless-${version}";
-  version = "0.0.13";
-  rev = "${version}";
+  version = "0.0.14";
 
   goPackagePath = "github.com/wallix/awless";
 
   src = fetchFromGitHub {
-    inherit rev;
-    owner = "wallix";
-    repo = "awless";
-    sha256 = "045n4r2mk40pjggsfcjlxni6q4arybs9x9raghqb9n8dyfg9v5kv";
+    owner  = "wallix";
+    repo   = "awless";
+    rev    = version;
+    sha256 = "1syxw8d9y1b4bdb1arsx05m5mxnd0dqp3nj7fk5j1v7cnnbja3hj";
   };
 
   meta = with stdenv.lib; {
     homepage = https://github.com/wallix/awless/;
     description = "A Mighty CLI for AWS";
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = with platforms; linux ++ darwin;
     license = licenses.asl20;
     maintainers = with maintainers; [ pradeepchhetri ];
   };

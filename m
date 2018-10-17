From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restic: 0.9.2 -> 0.9.3
Date: Wed, 17 Oct 2018 13:52:06 +0000
Message-ID: <48627.patch.b0b94d45c0df@nixpkgs.nixlore.dev>
In-Reply-To: <48627@nixpkgs.nixlore.dev>
References: <48627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48627/commits/b0b94d45c0df63f89d7b4e6acb9c25b437f6a2c8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/restic/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
index 453e31f5d13a..57366577d51d 100644
--- a/pkgs/tools/backup/restic/default.nix
+++ b/pkgs/tools/backup/restic/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "restic-${version}";
-  version = "0.9.2";
+  version = "0.9.3";
 
   goPackagePath = "github.com/restic/restic";
 
@@ -10,12 +10,13 @@ buildGoPackage rec {
     owner = "restic";
     repo = "restic";
     rev = "v${version}";
-    sha256 = "0kl8yk636i3y7f2kd43pydjh4pv7hhq09p5k54jlysnrbf2kjb4h";
+    sha256 = "0l35pdrq1hhcz3cb2qm267m6846mxfwbl1adk2kp748b2q55pdma";
   };
 
+
   buildPhase = ''
     cd go/src/${goPackagePath}
-    go run build.go
+    GO111MODULE=on GOCACHE=`mktemp -d` go run -mod=vendor build.go
   '';
 
   installPhase = ''

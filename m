From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] jasper: add license
Date: Thu, 01 Nov 2018 20:39:22 +0000
Message-ID: <49614.patch.b13ab27360d0@nixpkgs.nixlore.dev>
In-Reply-To: <49614@nixpkgs.nixlore.dev>
References: <49614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49614/commits/b13ab27360d022262ac0e3d04f48d5b5e672a15b
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                              | 4 ++++
 pkgs/development/libraries/jasper/default.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 940baf53b7c3..092cbbbdb25a 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -400,6 +400,10 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     free = false;
   };
 
+  jasper = spdx {
+    spdxId = "JasPer-2.0";
+    fullName = "JasPer License";
+  };
 
   lgpl2 = spdx {
     spdxId = "LGPL-2.0";
diff --git a/pkgs/development/libraries/jasper/default.nix b/pkgs/development/libraries/jasper/default.nix
index de4848c7dda4..eb9282274328 100644
--- a/pkgs/development/libraries/jasper/default.nix
+++ b/pkgs/development/libraries/jasper/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     homepage = https://www.ece.uvic.ca/~frodo/jasper/;
     description = "JPEG2000 Library";
     platforms = platforms.unix;
+    license = licenses.jasper;
     maintainers = with maintainers; [ pSub ];
   };
 }

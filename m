From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] at: add link to nixos test
Date: Fri, 09 Nov 2018 14:24:33 +0000
Message-ID: <50026.patch.4dfaa3d8f921@nixpkgs.nixlore.dev>
In-Reply-To: <50026@nixpkgs.nixlore.dev>
References: <50026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50026/commits/4dfaa3d8f92127dd2e14d94b672bd77365d5165c
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/atd.nix              | 1 +
 pkgs/tools/system/at/default.nix | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/atd.nix b/nixos/tests/atd.nix
index 25db72799241..87fba901e558 100644
--- a/nixos/tests/atd.nix
+++ b/nixos/tests/atd.nix
@@ -4,6 +4,7 @@ import ./make-test.nix ({ pkgs, ... }:
   name = "atd";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ bjornfor ];
+    timeout = 200;
   };
 
   machine =
diff --git a/pkgs/tools/system/at/default.nix b/pkgs/tools/system/at/default.nix
index 1e3bf0c0050c..74e0c3623e52 100644
--- a/pkgs/tools/system/at/default.nix
+++ b/pkgs/tools/system/at/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, bison, flex, pam
+{ stdenv, fetchurl, fetchpatch, bison, flex, pam, nixosTests
 , sendmailPath ? "/run/wrappers/bin/sendmail"
 , atWrapperPath ? "/run/wrappers/bin/at"
 }:
@@ -55,5 +55,8 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.gpl2Plus;
     homepage = https://packages.qa.debian.org/at;
     platforms = stdenv.lib.platforms.linux;
+    tests = {
+      nixos-module = nixosTests.atd;
+    };
   };
 }

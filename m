From: "Marcus Crestani" <marcus@crestani.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxkbcommon: Remove `--version-script` from Makefile on Darwin.
Date: Sun, 27 Sep 2015 15:43:05 +0000
Message-ID: <10094.patch.5efc56280755@nixpkgs.nixlore.dev>
In-Reply-To: <10094@nixpkgs.nixlore.dev>
References: <10094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10094/commits/5efc562807559b4053b89b463cc9760ddb3aacb0
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxkbcommon/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
index 6c3314e09230..20f0ec5c07f8 100644
--- a/pkgs/development/libraries/libxkbcommon/default.nix
+++ b/pkgs/development/libraries/libxkbcommon/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, yacc, flex, xkeyboard_config, libxcb }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (rec {
   name = "libxkbcommon-0.5.0";
 
   src = fetchurl {
@@ -19,3 +19,12 @@ stdenv.mkDerivation rec {
     homepage = http://xkbcommon.org;
   };
 }
+
+// 
+
+# --version-script as an argument to `ld` is not supported on OS X
+stdenv.lib.optionalAttrs stdenv.isDarwin {
+  preBuild =  ''
+    sed -i 's/,--version-script=.*$//' Makefile
+  '';
+})

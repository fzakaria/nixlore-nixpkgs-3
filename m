From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yder: Disable systemd on non-linux
Date: Tue, 02 Jul 2019 17:28:55 +0000
Message-ID: <64156.patch.d80ea6aa4d6a@nixpkgs.nixlore.dev>
In-Reply-To: <64156@nixpkgs.nixlore.dev>
References: <64156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64156/commits/d80ea6aa4d6ab52d9854d83baa8acdf1b9b1b598
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/yder/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/yder/default.nix b/pkgs/development/libraries/yder/default.nix
index 1b537c046db0..f6a9633a633f 100644
--- a/pkgs/development/libraries/yder/default.nix
+++ b/pkgs/development/libraries/yder/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, lib, fetchFromGitHub, cmake, orcania, systemd, check, subunit }:
+{ stdenv, lib, fetchFromGitHub, cmake, orcania, systemd, check, subunit
+, withSystemd ? stdenv.isLinux
+}:
+assert withSystemd -> systemd != null;
 stdenv.mkDerivation rec {
   pname = "yder";
   version = "1.4.6";
@@ -18,13 +21,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ orcania ];
+  buildInputs = [ orcania ] ++ lib.optional withSystemd systemd;
 
   checkInputs = [ check subunit ];
 
   cmakeFlags = [
     "-DBUILD_YDER_TESTING=on"
-  ];
+  ] ++ lib.optional (!withSystemd) "-DWITH_JOURNALD=off";
 
   doCheck = true;
 
@@ -37,6 +40,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/babelouest/yder";
     license = licenses.lgpl21;
     maintainers = with maintainers; [ johnazoidberg ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 }

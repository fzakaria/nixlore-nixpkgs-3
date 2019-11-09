From: "Nazarii Bardiuk" <nazarii@bardiuk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatterino2: unstable-2019-05-11 -> unstable-2019-11-02 (with qt fix)
Date: Sat, 09 Nov 2019 22:51:18 +0000
Message-ID: <73143.patch.e1c3aa7dfa29@nixpkgs.nixlore.dev>
In-Reply-To: <73143@nixpkgs.nixlore.dev>
References: <73143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73143/commits/e1c3aa7dfa291415dd76a5c51e18f08b8a55957f
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chatterino2/default.nix                   | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
index becf828a8567..b90118e1fbeb 100644
--- a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
+++ b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, pkgconfig, fetchFromGitHub, qtbase, qtsvg, qtmultimedia, qmake, boost, openssl }:
+{ stdenv, mkDerivation, pkgconfig, fetchFromGitHub, qtbase, qtsvg, qtmultimedia, qmake, boost, openssl }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "chatterino2";
-  version = "unstable-2019-05-11";
+  version = "unstable-2019-11-02";
   src = fetchFromGitHub {
-    owner = "fourtf";
+    owner = "Chatterino";
     repo = pname;
-    rev = "8c46cbf571dc8fd77287bf3186445ff52b1d1aaf";
-    sha256 = "0i2385hamhd9i7jdy906cfrd81cybw524j92l87c8pzrkxphignk";
+    rev = "556c2ae";
+    sha256 = "09lasf1y4rdzhb638pw6m0iw0kdn9b9pz495z15msgqidfzspv5x";
     fetchSubmodules = true;
   };
   nativeBuildInputs = [ qmake pkgconfig ];
@@ -17,10 +17,9 @@ stdenv.mkDerivation rec {
     longDescription = ''
       Chatterino is a chat client for Twitch chat. It aims to be an
       improved/extended version of the Twitch web chat. Chatterino 2 is
-      the second installment of the Twitch chat client series
-      "Chatterino".
-  '';
-    homepage = "https://github.com/fourtf/chatterino2";
+      the second installment of the Twitch chat client series "Chatterino".
+    '';
+    homepage = "https://github.com/Chatterino/chatterino2";
     license = licenses.mit;
     platforms = platforms.unix;
     maintainers = with maintainers; [ rexim ];

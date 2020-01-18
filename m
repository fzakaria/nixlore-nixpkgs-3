From: "ldesgoui" <ldesgoui@ldesgoui.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chatterino2: import and use mkDerivation
Date: Sat, 18 Jan 2020 21:29:38 +0000
Message-ID: <77994.patch.7e1bca75f066@nixpkgs.nixlore.dev>
In-Reply-To: <77994@nixpkgs.nixlore.dev>
References: <77994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77994/commits/7e1bca75f066a2a48c726956a944b092939ed238
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change reflects "new" requirements with the QT infrastructure,
namely, allowing the package caller to provider a "deriver".
https://nixos.org/nixpkgs/manual/#sec-language-qt
---
 .../chatterino2/default.nix                   | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
index becf828a8567..e16f5a370c55 100644
--- a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
+++ b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, pkgconfig, fetchFromGitHub, qtbase, qtsvg, qtmultimedia, qmake, boost, openssl }:
+{ stdenv, pkgconfig, fetchFromGitHub, qtbase, qtsvg, qtmultimedia, qmake, boost, openssl, mkDerivation }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "chatterino2";
   version = "unstable-2019-05-11";
   src = fetchFromGitHub {
@@ -10,8 +10,20 @@ stdenv.mkDerivation rec {
     sha256 = "0i2385hamhd9i7jdy906cfrd81cybw524j92l87c8pzrkxphignk";
     fetchSubmodules = true;
   };
-  nativeBuildInputs = [ qmake pkgconfig ];
-  buildInputs = [ qtbase qtsvg qtmultimedia boost openssl ];
+
+  nativeBuildInputs = [
+    qmake
+    pkgconfig
+  ];
+
+  buildInputs = [
+    qtbase
+    qtsvg
+    qtmultimedia
+    boost
+    openssl
+  ];
+
   meta = with stdenv.lib; {
     description = "A chat client for Twitch chat";
     longDescription = ''

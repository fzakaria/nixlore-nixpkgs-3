From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] openmoji-black,openmoji-color: 12.4.0 -> 13.1.0
Date: Tue, 01 Oct 2019 13:45:56 +0000
Message-ID: <70177.patch.4e12e3002a6a@nixpkgs.nixlore.dev>
In-Reply-To: <70177@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177/commits/4e12e3002a6a66518203e6d72a1dcef4591022cb
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/openmoji/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index 52072f45230e..b2afde61bd64 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -1,4 +1,5 @@
-{ stdenv
+{ lib
+, stdenv
 , fetchFromGitHub
 , scfbuild
 , python3Packages
@@ -13,13 +14,13 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "openmoji";
-  version = "12.4.0";
+  version = "13.1.0";
 
   src = fetchFromGitHub {
     owner = "hfg-gmuend";
     repo = pname;
     rev = version;
-    sha256 = "0zis0i7fn7dqv39c9ms7f1p4dqqzwdfwkdgrijaak1cmb8rkn3a0";
+    sha256 = "sha256-7G6a+LFq79njyPhnDhhSJ98Smw5fWlfcsFj6nWBPsSk=";
   };
 
   nativeBuildInputs = [
@@ -60,7 +61,7 @@ in stdenv.mkDerivation rec {
     install -Dm644 ${filename} $out/share/fonts/truetype/${filename}
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     license = licenses.cc-by-sa-40;
     maintainers = with maintainers; [ fgaz ];
     platforms = platforms.all;
@@ -69,4 +70,3 @@ in stdenv.mkDerivation rec {
     description = "Open-source emojis for designers, developers and everyone else";
   };
 }
-

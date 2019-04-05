From: "AesaKamar" <aesa.kamar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add some stuff
Date: Fri, 05 Apr 2019 02:46:12 +0000
Message-ID: <58990.patch.89a55a89f7b5@nixpkgs.nixlore.dev>
In-Reply-To: <58990@nixpkgs.nixlore.dev>
References: <58990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58990/commits/89a55a89f7b5e4281cdf059bf31f28a759a465fb
X-GitHub-Login: AesaKamar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/darwin/8.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/darwin/8.nix b/pkgs/development/compilers/openjdk/darwin/8.nix
index c5c9f1991e6f..3f366b19315a 100644
--- a/pkgs/development/compilers/openjdk/darwin/8.nix
+++ b/pkgs/development/compilers/openjdk/darwin/8.nix
@@ -6,13 +6,14 @@ let
     sha256 = "0nk7m0lgcbsvldq2wbfni2pzq8h818523z912i7v8hdcij5s48c0";
   };
 
+  update = "202";
   jdk = stdenv.mkDerivation {
-    name = "zulu1.8.0_202-8.36.0.1";
+    name = "openjdk-zulu-8u${update}";
 
     src = fetchurl {
       url = "http://cdn.azul.com/zulu/bin/zulu8.36.0.1-ca-jdk8.0.202-macosx_x64.zip";
       sha256 = "37556902100779fc2a1aab88015fb59de383a75054e7dd50975b004779a02269";
-      curlOpts = "-H Referer:https://www.azul.com/downloads/zulu/zulu-linux/";
+      curlOpts = "-H Referer:https://www.azul.com/downloads/zulu/";
     };
 
     buildInputs = [ unzip freetype ];

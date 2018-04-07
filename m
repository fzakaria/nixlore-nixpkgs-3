From: "mingchuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spin: fix build
Date: Sat, 07 Apr 2018 07:27:37 +0000
Message-ID: <38542.patch.6c1d3c69d124@nixpkgs.nixlore.dev>
In-Reply-To: <38542@nixpkgs.nixlore.dev>
References: <38542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38542/commits/6c1d3c69d124c7f46ca6a14a6e863f13cd4eac5a
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream have fixed the issue that archive was compressed twice
---
 pkgs/development/tools/analysis/spin/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/tools/analysis/spin/default.nix b/pkgs/development/tools/analysis/spin/default.nix
index 1be5655b1e53..7a2ed0cedd93 100644
--- a/pkgs/development/tools/analysis/spin/default.nix
+++ b/pkgs/development/tools/analysis/spin/default.nix
@@ -12,7 +12,7 @@ in stdenv.mkDerivation rec {
 
   src = requireFile {
     name = "spin${url-version}.tar.gz";
-    sha256 = "1rpazi5fj772121cn7r85fxypmaiv0x6x2l82b5y1xqzyf0fi4ph";
+    sha256 = "1rvamdsf0igzpndlr4ck7004jw9x1bg4xyf78zh5k9sp848vnd80";
     message = ''
       reCAPTCHA is preventing us to download the file for you.
       Please download it at http://spinroot.com/spin/Src/index.html
@@ -25,12 +25,6 @@ in stdenv.mkDerivation rec {
 
   sourceRoot = "Spin/Src${version}";
 
-  unpackPhase = ''
-    # The archive is compressed twice
-    gunzip -c $src > spin.tar.gz
-    tar -xzf spin.tar.gz
-  '';
-
   installPhase = ''
     install -Dm755 spin $out/bin/spin
     wrapProgram $out/bin/spin \

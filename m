From: "Matthias C. M. Troffaes" <matthias.troffaes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] partclone: use fetchFromGitHub and fix sha256
Date: Mon, 07 Dec 2015 15:22:14 +0000
Message-ID: <11526.patch.e8d97ef4f575@nixpkgs.nixlore.dev>
In-Reply-To: <11526@nixpkgs.nixlore.dev>
References: <11526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11526/commits/e8d97ef4f575dfa14fd9421ce3700f4db306a636
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/partclone/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/backup/partclone/default.nix b/pkgs/tools/backup/partclone/default.nix
index 928c0494a1cb..3b432ea609de 100644
--- a/pkgs/tools/backup/partclone/default.nix
+++ b/pkgs/tools/backup/partclone/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl
+{stdenv, fetchFromGitHub
 , pkgconfig, libuuid
 , e2fsprogs
 }:
@@ -6,10 +6,11 @@ stdenv.mkDerivation {
   name = "partclone-stable";
   enableParallelBuilding = true;
 
-  src = fetchurl {
-    url = https://codeload.github.com/Thomas-Tsai/partclone/legacy.tar.gz/stable;
-    sha256 = "12bnhljc4n4951p5c05gc7z5qwdsjpx867ad1npmgsm8d9w941sn";
-    name = "Thomas-Tsai-partclone-stable-20150722.tar.gz";
+  src = fetchFromGitHub {
+    owner = "Thomas-Tsai";
+    repo = "partclone";
+    rev = "stable";
+    sha256 = "0q3brjmnldpr89nhbiajxg3gncz0nagc34n7q2723lpz7bn28w3z";
   };
 
   buildInputs = [e2fsprogs pkgconfig libuuid];

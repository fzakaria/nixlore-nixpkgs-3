From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] haiti: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:04:10 +0000
Message-ID: <527421.patch.db3b0f323e33@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/db3b0f323e33d0145f2dfea751853c875b1d5931
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haiti/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/haiti/package.nix b/pkgs/by-name/ha/haiti/package.nix
index b6719923ecd5..2ca9864ff16b 100644
--- a/pkgs/by-name/ha/haiti/package.nix
+++ b/pkgs/by-name/ha/haiti/package.nix
@@ -2,7 +2,7 @@
   fetchFromGitHub,
   lib,
   makeWrapper,
-  ruby,
+  ruby_3_4,
   stdenv,
   versionCheckHook,
 }:
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
-    ruby
+    ruby_3_4
   ];
 
   paintSrc = fetchFromGitHub {
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     for i in $out/lib/bin/*;
     do
       filename=$(basename $i)
-      makeWrapper ${lib.getExe ruby} $out/bin/$filename \
+      makeWrapper ${lib.getExe ruby_3_4} $out/bin/$filename \
       --set GEM_PATH $out/lib \
       --add-flags $out/lib/bin/$filename
     done

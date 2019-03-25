From: "Se De" <Sede7473@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] colorls: add warning to run fc-cache -r
Date: Mon, 25 Mar 2019 20:17:34 +0000
Message-ID: <58289.patch.a36d81e4667f@nixpkgs.nixlore.dev>
In-Reply-To: <58289@nixpkgs.nixlore.dev>
References: <58289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58289/commits/a36d81e4667f7552f2a34b8ed73c61b9d9ac480a
X-GitHub-Login: SomeDer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/colorls/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/colorls/default.nix b/pkgs/tools/misc/colorls/default.nix
index 34543d7e1c44..4346dc025b44 100644
--- a/pkgs/tools/misc/colorls/default.nix
+++ b/pkgs/tools/misc/colorls/default.nix
@@ -1,4 +1,4 @@
-{ buildRubyGem, ruby, fetchurl, fontconfig, stdenv }:
+{ buildRubyGem, ruby, fetchurl, stdenv }:
 
 let
   gemName = "colorls";
@@ -51,7 +51,9 @@ buildRubyGem {
   postInstall = ''
     mkdir -p $out/share/fonts
     cp ${nerdFont} "$out/share/fonts/"
-    ${fontconfig}/bin/fc-cache -fv $out/share/fonts || true
+    printf '\033[0;31m' # red
+    echo "You may need to run fc-cache -r and/or open a new terminal for fonts to work"
+    printf '\033[0m' # no color
   '';
 
   meta = {

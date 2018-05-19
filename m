From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghostscript: 9.22 -> 9.23
Date: Sat, 19 May 2018 09:10:51 +0000
Message-ID: <40763.patch.f70fa1c7010b@nixpkgs.nixlore.dev>
In-Reply-To: <40763@nixpkgs.nixlore.dev>
References: <40763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40763/commits/f70fa1c7010bec98c214f1f001162782ebf44f73
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c21d2c4eecbfe8a24767782dd825cd387c0b315)
---
 pkgs/misc/ghostscript/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 182e176cacba..71bc123a670b 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -9,8 +9,8 @@ assert x11Support -> xlibsWrapper != null;
 assert cupsSupport -> cups != null;
 let
   version = "9.${ver_min}";
-  ver_min = "22";
-  sha256 = "1fyi4yvdj39bjgs10klr31cda1fbx1ar7a7b7yz7v68gykk65y61";
+  ver_min = "23";
+  sha256 = "1ng8d9fm5lza7k1f7ybc791275c07z5hcmpkrl2i226nshkxrkhz";
 
   fonts = stdenv.mkDerivation {
     name = "ghostscript-fonts";
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     cp -r Resource "$out/share/ghostscript/${version}"
 
     mkdir -p "$doc/share/ghostscript/${version}"
-    mv "$out/share/ghostscript/${version}"/{doc,examples} "$doc/share/ghostscript/${version}/"
+    mv "$out/share/ghostscript/${version}"/doc "$doc/share/ghostscript/${version}/"
 
     ln -s "${fonts}" "$out/share/ghostscript/fonts"
   '' + stdenv.lib.optionalString stdenv.isDarwin ''

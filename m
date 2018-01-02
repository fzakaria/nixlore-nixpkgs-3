From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delve: Build on darwin
Date: Tue, 02 Jan 2018 10:24:04 +0000
Message-ID: <33326.patch.d7ab19d9c0a9@nixpkgs.nixlore.dev>
In-Reply-To: <33326@nixpkgs.nixlore.dev>
References: <33326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33326/commits/d7ab19d9c0a98eefb6093ae850e87e6a0d7874f4
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/delve/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
index 66bceb92453b..3671a3dcca9b 100644
--- a/pkgs/development/tools/delve/default.nix
+++ b/pkgs/development/tools/delve/default.nix
@@ -14,11 +14,11 @@ buildGoPackage rec {
     sha256 = "1241zqyimgqil4qd72f0yiw935lkdmfr88kvqbkn9n05k7xhdg30";
   };
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "debugger for the Go programming language";
     homepage = https://github.com/derekparker/delve;
-    maintainers = with stdenv.lib.maintainers; [ vdemeester ];
-    license = stdenv.lib.licenses.mit;
-    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ vdemeester ];
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
   };
 }

From: "Petr Kracik" <petrkr@petrkr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] trezor-cipiher-key-value: added spaces (codestyle), added license unfree (no upstream license specified)
Date: Thu, 28 Feb 2019 23:56:49 +0000
Message-ID: <56551.patch.3625725a0778@nixpkgs.nixlore.dev>
In-Reply-To: <56551@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551/commits/3625725a0778c9ff375fc58a3fed2b129e644cda
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/trezor-cipher-key-value/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/trezor-cipher-key-value/default.nix b/pkgs/tools/misc/trezor-cipher-key-value/default.nix
index 18f79b75ae16..570caba697d4 100644
--- a/pkgs/tools/misc/trezor-cipher-key-value/default.nix
+++ b/pkgs/tools/misc/trezor-cipher-key-value/default.nix
@@ -17,12 +17,12 @@ buildGoPackage rec {
   };
 
   patchPhase = ''
-  sed -i 's|/lib/cryptsetup/askpass|trezor-askpass|g' "main.go"
+    sed -i 's|/lib/cryptsetup/askpass|trezor-askpass|g' "main.go"
   '';
 
   # Compile helper Askpass from debian cryptsetup package
   postInstall = ''
-  gcc -pedantic -std=c99 $src/tools/askpass.c -o $bin/bin/trezor-askpass
+    gcc -pedantic -std=c99 $src/tools/askpass.c -o $bin/bin/trezor-askpass
   '';
 
   goDeps = ./deps.nix;
@@ -30,7 +30,7 @@ buildGoPackage rec {
   meta = with stdenv.lib; {
     description = "Pipeline utlility to encrypt/decrypt values using TREZOR device";
     homepage = https://www.github.com/xaionaro-go/trezorCipherKeyValue;
-    #license = licenses.lgpl3;
+    license = stdenv.lib.licenses.unfree;
     maintainers = with maintainers; [ petrkr ];
     platforms = platforms.linux;
   };

From: "Hamish Mackenzie" <Hamish.K.Mackenzie@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-fonts: Fix macOS argument list limit issue
Date: Thu, 25 Oct 2018 03:17:48 +0000
Message-ID: <49085.patch.9cc3aaa67635@nixpkgs.nixlore.dev>
In-Reply-To: <49085@nixpkgs.nixlore.dev>
References: <49085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49085/commits/9cc3aaa67635e3144a0b9c13e2c52425933dda94
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/google-fonts/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
index 0be58d06fa4d..207f3615d1b4 100644
--- a/pkgs/data/fonts/google-fonts/default.nix
+++ b/pkgs/data/fonts/google-fonts/default.nix
@@ -37,9 +37,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     dest=$out/share/fonts/truetype
-    mkdir -p $dest
-    find . -name "*.ttf" -exec cp -v {} $dest \;
-    chmod -x $dest/*.ttf
+    find . -name '*.ttf' -exec install -m 444 -Dt $dest '{}' +
   '';
 
   meta = with stdenv.lib; {

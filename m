From: "Pavan Rikhi" <pavan.rikhi+agit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dina-font: fix the installPhase
Date: Tue, 09 Dec 2014 04:35:55 +0000
Message-ID: <5268.patch.ab012ecdb550@nixpkgs.nixlore.dev>
In-Reply-To: <5268@nixpkgs.nixlore.dev>
References: <5268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5268/commits/ab012ecdb550e5684a7d384bc05a9b14a2741b53
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/dina/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/dina/default.nix b/pkgs/data/fonts/dina/default.nix
index 0420b5ea4d22..da7a1bc5fb9e 100644
--- a/pkgs/data/fonts/dina/default.nix
+++ b/pkgs/data/fonts/dina/default.nix
@@ -13,14 +13,12 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
   patchPhase = "sed -i 's/microsoft-cp1252/ISO8859-1/' *.bdf";
-  preInstall = ''
-    export _get_font_size() {
+  installPhase = ''
+    _get_font_size() {
       _pt=$\{1%.bdf}
       _pt=$\{_pt#*-}
       echo $_pt
     }
-  '';
-  installPhase = ''
 
     for i in Dina_i400-*.bdf; do
         bdftopcf -t -o DinaItalic$(_get_font_size $i).pcf $i

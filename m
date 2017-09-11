From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aseprite: install desktop icons
Date: Mon, 11 Sep 2017 23:49:08 +0000
Message-ID: <29255.patch.247fa20962ec@nixpkgs.nixlore.dev>
In-Reply-To: <29255@nixpkgs.nixlore.dev>
References: <29255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29255/commits/247fa20962ec3c085dad0d53f50cbef46a01f30c
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/aseprite/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/aseprite/default.nix b/pkgs/applications/editors/aseprite/default.nix
index 420829199e14..9a0d1bb5e72c 100644
--- a/pkgs/applications/editors/aseprite/default.nix
+++ b/pkgs/applications/editors/aseprite/default.nix
@@ -53,9 +53,16 @@ stdenv.mkDerivation rec {
     "-DENABLE_TAR=OFF"
   ];
 
-  postInstall = lib.optionalString unfree ''
+  postInstall = ''
+    # Install desktop icons.
+    src="$out/share/aseprite/data/icons"
+    for size in 16 32 48 64; do
+      dst="$out"/share/icons/hicolor/"$size"x"$size"
+      install -Dm644 "$src"/ase"$size".png "$dst"/apps/aseprite.png
+      install -Dm644 "$src"/doc"$size".png "$dst"/mimetypes/aseprite.png
+    done
     # Delete unneeded artifacts of bundled libraries.
-    rm -rf $out/include $out/lib
+    rm -rf "$out"/include "$out"/lib
   '';
 
   enableParallelBuilding = true;

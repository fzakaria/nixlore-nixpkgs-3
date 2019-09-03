From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/81] docs: The main page is index.html
Date: Tue, 03 Sep 2019 17:42:26 +0000
Message-ID: <68020.patch.2cdfc8083123@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/2cdfc80831236151b1acc0988321a878353fa236
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index 5d4d6959304d..3856aa8064ed 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -21,12 +21,10 @@ in pkgs.stdenv.mkDerivation {
     dest="$out/share/doc/nixpkgs"
     mkdir -p "$(dirname "$dest")"
     mv out/html "$dest"
-    mv "$dest/index.html" "$dest/manual.html"
-
     mv out/epub/manual.epub "$dest/nixpkgs-manual.epub"
 
     mkdir -p $out/nix-support/
-    echo "doc manual $dest manual.html" >> $out/nix-support/hydra-build-products
+    echo "doc manual $dest index.html" >> $out/nix-support/hydra-build-products
     echo "doc manual $dest nixpkgs-manual.epub" >> $out/nix-support/hydra-build-products
   '';
 }

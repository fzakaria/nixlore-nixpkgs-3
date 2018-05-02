From: "Yury G. Kudryashov" <urkud@urkud.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] asymptote: move Emacs Lisp files to $out/share/emacs/site-lisp/asymptote/
Date: Wed, 02 May 2018 19:57:41 +0000
Message-ID: <39878.patch.d207e043d331@nixpkgs.nixlore.dev>
In-Reply-To: <39878@nixpkgs.nixlore.dev>
References: <39878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39878/commits/d207e043d3315330e5011be63783a335f645c9d0
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, emacs can find the 'asymptote' mode.
---
 pkgs/tools/graphics/asymptote/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
index 7337cd227a2e..01ddd6ba7fc5 100644
--- a/pkgs/tools/graphics/asymptote/default.nix
+++ b/pkgs/tools/graphics/asymptote/default.nix
@@ -51,7 +51,9 @@ stdenv.mkDerivation {
     rmdir $out/share/info/asymptote
     rm $out/share/info/dir
 
-    rm -rf "$out"/share/texmf
+    rm -rfv "$out"/share/texmf
+    mkdir -pv "$out"/share/emacs/site-lisp/${s.name}
+    mv -v "$out"/share/asymptote/*.el "$out"/share/emacs/site-lisp/${s.name}
   '';
 
   enableParallelBuilding = true;

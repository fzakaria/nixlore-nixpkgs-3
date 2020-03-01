From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sgt-puzzles: change desktop icon to full path in desktop files.
Date: Sun, 01 Mar 2020 23:32:34 +0000
Message-ID: <81477.patch.ab98bf570fff@nixpkgs.nixlore.dev>
In-Reply-To: <81477@nixpkgs.nixlore.dev>
References: <81477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81477/commits/ab98bf570fff40b0999907e079158382597bc649
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/sgt-puzzles/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
index 7ac32fa2d2fd..f43450332732 100644
--- a/pkgs/games/sgt-puzzles/default.nix
+++ b/pkgs/games/sgt-puzzles/default.nix
@@ -42,8 +42,8 @@ stdenv.mkDerivation rec {
           --set-key Exec --set-value $i \
           --set-key Name --set-value $i \
           --set-key Comment --set-value "${meta.description}" \
-          --set-key Categories --set-value LogicGame \
-          --set-key Icon --set-value $i-48d24 $i.desktop
+          --set-key Categories --set-value Game \
+          --set-key Icon --set-value $out/share/icons/hicolor/48x48/apps/$i-48d24 $i.desktop
         rm $i.desktop
       done
     )

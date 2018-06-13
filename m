From: "Sebastien Maret" <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gildas: use the standard installPhase
Date: Wed, 13 Jun 2018 14:48:00 +0000
Message-ID: <41929.patch.ba2f45c1829e@nixpkgs.nixlore.dev>
In-Reply-To: <41929@nixpkgs.nixlore.dev>
References: <41929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41929/commits/ba2f45c1829e4a2eff0012cd5f83ec7a9553d475
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/gildas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/astronomy/gildas/default.nix b/pkgs/applications/science/astronomy/gildas/default.nix
index bd7288f2e9c8..da575b5cdd4a 100644
--- a/pkgs/applications/science/astronomy/gildas/default.nix
+++ b/pkgs/applications/science/astronomy/gildas/default.nix
@@ -33,10 +33,10 @@ stdenv.mkDerivation rec {
 
   buildPhase=''
     make depend
-    make install
+    make
   '';
 
-  installPhase=''
+  postInstall=''
     mkdir -p $out/bin
     cp -a ../gildas-exe-${srcVersion}/* $out
     mv $out/$GAG_EXEC_SYSTEM $out/libexec

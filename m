From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xcas, giac: add myself as maintainer
Date: Sat, 30 Sep 2017 10:33:12 +0000
Message-ID: <29947.patch.10a612120fc7@nixpkgs.nixlore.dev>
In-Reply-To: <29947@nixpkgs.nixlore.dev>
References: <29947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29947/commits/10a612120fc7426c7038fdac9a1d1fefed2b3fa9
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                             | 1 +
 pkgs/applications/science/math/giac/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index a978313c42c1..28636f64aa66 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -575,6 +575,7 @@
   swarren83 = "Shawn Warren <shawn.w.warren@gmail.com>";
   swflint = "Samuel W. Flint <swflint@flintfam.org>";
   swistak35 = "Rafał Łasocha <me@swistak35.com>";
+  symphorien = "Guillaume Girol <symphorien_nixpkgs@xlumurb.eu>";
   szczyp = "Szczyp <qb@szczyp.com>";
   sztupi = "Attila Sztupak <attila.sztupak@gmail.com>";
   taeer = "Taeer Bar-Yam <taeer@necsi.edu>";
diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
index d1645bf90107..5f1af4fe9c60 100644
--- a/pkgs/applications/science/math/giac/default.nix
+++ b/pkgs/applications/science/math/giac/default.nix
@@ -59,5 +59,6 @@ stdenv.mkDerivation rec {
     ## xcas is buildable on darwin but there are specific instructions I could
     ## not test
     platforms = platforms.linux;
+    maintainers = [ maintainers.symphorien ];
   };
 }

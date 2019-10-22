From: "Christoph Ruegge" <c.ruegge@math.uni-goettingen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texmaker: avoid shell expansion when setting qmakeFlags
Date: Tue, 22 Oct 2019 13:58:49 +0000
Message-ID: <71675.patch.97f734a4f15f@nixpkgs.nixlore.dev>
In-Reply-To: <71675@nixpkgs.nixlore.dev>
References: <71675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71675/commits/97f734a4f15fba8f962b3808a94b5979db46d114
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/texmaker/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/texmaker/default.nix b/pkgs/applications/editors/texmaker/default.nix
index a4bc4dc03215..71043cb78fe1 100644
--- a/pkgs/applications/editors/texmaker/default.nix
+++ b/pkgs/applications/editors/texmaker/default.nix
@@ -13,10 +13,11 @@ mkDerivation rec {
   nativeBuildInputs = [ pkgconfig poppler qmake ];
   NIX_CFLAGS_COMPILE="-I${poppler.dev}/include/poppler";
 
-  preConfigure = ''
-    qmakeFlags="$qmakeFlags DESKTOPDIR=$out/share/applications ICONDIR=$out/share/pixmaps METAINFODIR=$out/share/metainfo"
-  '';
-
+  qmakeFlags = [
+    "DESKTOPDIR=${placeholder "out"}/share/applications"
+    "ICONDIR=${placeholder "out"}/share/pixmaps"
+    "METAINFODIR=${placeholder "out"}/share/metainfo"
+  ];
 
   enableParallelBuilding = true;
 

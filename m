From: "Frank Lanitz" <frank@frank.uvena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Make -with-vte-wrapper also support GTK3
Date: Fri, 04 Jan 2019 16:46:39 +0000
Message-ID: <53409.patch.36075e89ee01@nixpkgs.nixlore.dev>
In-Reply-To: <53409@nixpkgs.nixlore.dev>
References: <53409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53409/commits/36075e89ee01a734c918973ed74b446b302563b2
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/geany/with-vte.nix | 13 ++++++++++---
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/geany/with-vte.nix b/pkgs/applications/editors/geany/with-vte.nix
index ac35560c7f63..0893b14b5c92 100644
--- a/pkgs/applications/editors/geany/with-vte.nix
+++ b/pkgs/applications/editors/geany/with-vte.nix
@@ -1,8 +1,15 @@
-{ runCommand, makeWrapper, geany, gnome2 }:
-let name = builtins.replaceStrings ["geany-"] ["geany-with-vte-"] geany.name;
+{ runCommand
+, makeWrapper
+, geany
+, gnome
+}:
+
+let
+  name = builtins.replaceStrings ["geany-"] ["geany-with-vte-"] geany.name;
 in
+
 runCommand "${name}" { nativeBuildInputs = [ makeWrapper ]; inherit (geany.meta); } "
    mkdir -p $out
    ln -s ${geany}/share $out
-   makeWrapper ${geany}/bin/geany $out/bin/geany --prefix LD_LIBRARY_PATH : ${gnome2.vte}/lib
+   makeWrapper ${geany}/bin/geany $out/bin/geany --prefix LD_LIBRARY_PATH : ${gnome.vte}/lib
 "
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4d1b477f752..dc1cac5ecc77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17005,7 +17005,7 @@ in
   gcal = callPackage ../applications/misc/gcal { };
 
   geany = callPackage ../applications/editors/geany { gtk=gtk2; };
-  geany-with-vte = callPackage ../applications/editors/geany/with-vte.nix { };
+  geany-with-vte = callPackage ../applications/editors/geany/with-vte.nix { gnome=gnome2; };
 
   ghostwriter = libsForQt5.callPackage ../applications/editors/ghostwriter { };
 

From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skrooge: update from 1.3.2 to 1.10.0
Date: Tue, 02 Dec 2014 18:29:33 +0000
Message-ID: <5209.patch.bc95472fb7d0@nixpkgs.nixlore.dev>
In-Reply-To: <5209@nixpkgs.nixlore.dev>
References: <5209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5209/commits/bc95472fb7d0f27ddc665267d3de56a9ed2719c5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/skrooge/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/skrooge/default.nix b/pkgs/applications/office/skrooge/default.nix
index dfb4c243c8cf..a12849cf2099 100644
--- a/pkgs/applications/office/skrooge/default.nix
+++ b/pkgs/applications/office/skrooge/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchurl, kdelibs, grantlee, qca2, libofx, gettext }:
+{ stdenv, fetchurl, libxslt, kdelibs, kdepimlibs, grantlee, qjson, qca2, libofx, sqlite, gettext }:
 
 stdenv.mkDerivation rec {
-  name = "skrooge-1.3.2";
+  name = "skrooge-1.10.0";
 
   src = fetchurl {
-    url = "http://skrooge.org/files/${name}.tar.bz2";
-    sha256 = "18j36yamxzfwpnnnjiach22q9088c2nlcilzh2p24gjhgnnd0v6r";
+    url = "http://download.kde.org/stable/skrooge/${name}.tar.bz2";
+    sha256 = "0rsw2xdgws5bvnf3h4hg16liahigcxgaxls7f8hzr9wipxx5xqda";
   };
 
-  buildInputs = [ kdelibs grantlee qca2 libofx ];
+  buildInputs = [ libxslt kdelibs kdepimlibs grantlee qjson qca2 libofx sqlite ];
 
   nativeBuildInputs = [ gettext ];
 
@@ -16,5 +16,6 @@ stdenv.mkDerivation rec {
     inherit (kdelibs.meta) platforms;
     description = "A personal finance manager for KDE";
     maintainers = [ stdenv.lib.maintainers.urkud ];
+    license = stdenv.lib.licenses.gpl3;
   };
 }

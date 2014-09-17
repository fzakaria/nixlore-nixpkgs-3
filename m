From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] LASzip: michelk as maintainer; adjust description; remove blank-lines; using sha256
Date: Wed, 17 Sep 2014 13:15:42 +0000
Message-ID: <4128.patch.d3098a7697fd@nixpkgs.nixlore.dev>
In-Reply-To: <4128@nixpkgs.nixlore.dev>
References: <4128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4128/commits/d3098a7697fde640690c7dcbcaa470ed924154dd
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           | 1 +
 pkgs/development/libraries/LASzip/default.nix | 9 ++++-----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 3b42dd620794..e34d8ff7a722 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -79,6 +79,7 @@
   marcweber = "Marc Weber <marco-oweber@gmx.de>";
   matejc = "Matej Cotman <cotman.matej@gmail.com>";
   meisternu = "Matt Miemiec <meister@krutt.org>";
+  michelk = "Michel Kuhlmann <michel@kuhlmanns.info>"
   modulistic = "Pablo Costa <modulistic@gmail.com>";
   mornfall = "Petr Ročkai <me@mornfall.net>";
   MP2E = "Cray Elliott <MP2E@archlinux.us>";
diff --git a/pkgs/development/libraries/LASzip/default.nix b/pkgs/development/libraries/LASzip/default.nix
index 59c7b0805428..f83170e70a43 100644
--- a/pkgs/development/libraries/LASzip/default.nix
+++ b/pkgs/development/libraries/LASzip/default.nix
@@ -2,21 +2,20 @@
 
 stdenv.mkDerivation rec {
   version = "2.2.0";
-  name = "laszip-${version}";
+  name = "LASzip-${version}";
 
   src = fetchurl {
-
     url = "https://github.com/LASzip/LASzip/archive/v${version}.tar.gz";
-    md5 = "5b8a7c713bd79e0d1d7f7cc8fe9e59bb";
+    sha256 = "b8e8cc295f764b9d402bc587f3aac67c83ed8b39f1cb686b07c168579c61fbb2";
   };
   
   buildInputs = [cmake];
 
   meta = {
-
-    description = "LASzip  quickly turns bulky LAS files into compact LAZ files without information loss";
+    description = "Turn quickly bulky LAS files into compact LAZ files without information loss";
     homepage = http://www.laszip.org;
     license = stdenv.lib.licenses.lgpl2;
+    maintainer = stdenv.maintainers.michelk;
     platforms = stdenv.lib.platforms.linux;
   };
 }

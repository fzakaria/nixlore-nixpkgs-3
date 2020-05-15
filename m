From: "Pascal Winkelmann" <pascal@wnklmnn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] incorporate suggested changes from pull request
Date: Fri, 15 May 2020 09:23:17 +0000
Message-ID: <87875.patch.b94e8cc448e1@nixpkgs.nixlore.dev>
In-Reply-To: <87875@nixpkgs.nixlore.dev>
References: <87875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87875/commits/b94e8cc448e1c834b42bf0704748981833ef1a72
X-GitHub-Login: wnklmnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/jugglinglab/default.nix | 16 ++++++++--------
 pkgs/top-level/all-packages.nix         |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/jugglinglab/default.nix b/pkgs/tools/misc/jugglinglab/default.nix
index 6ef3a39353d5..32c45b31a17d 100644
--- a/pkgs/tools/misc/jugglinglab/default.nix
+++ b/pkgs/tools/misc/jugglinglab/default.nix
@@ -1,13 +1,12 @@
-{ stdenv, fetchgit, jre, makeWrapper, ant, jdk }:
+{ stdenv, fetchFromGitHub, jre, makeWrapper, ant, jdk }:
 stdenv.mkDerivation rec {
-  major= "1";
-  minor = "2";
-  version = "${major}.${minor}";
+  version = "1.2.1";
   name = "jugglinglab";
-  src = fetchgit {
-    url = "https://github.com/jkboyce/jugglinglab";
-    rev = "v${major}.${minor}";
-    sha256 = "1p62kb9hfch7pi4way18c5mgky4xbxcrfgrw0hd25sd6cpr88z92";
+  src = fetchFromGitHub {
+    owner = "jkboyce";
+    repo = "jugglinglab";
+    rev = "1908012682d8c39a9b92248a20f285455104c510"; # v1.2.1 does not have a tag on Github
+    sha256 = "0dvcyjwynvapqbjchrln59vdskrm3w6kh0knxcn4bx61vcz3171z";
   };
   buildInputs = [ jre ];
   nativeBuildInputs = [ ant jdk makeWrapper ];
@@ -26,5 +25,6 @@ stdenv.mkDerivation rec {
       description = "A program to visualize different juggling pattens";
       license = licenses.gpl2;
       maintainers = with maintainers; [ wnklmnn ];
+      platforms = platforms.all;
   };
 }
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21b192ff3f96..3331594eeb04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4468,6 +4468,8 @@ in
 
   jucipp = callPackage ../applications/editors/jucipp { };
 
+  jugglinglab = callPackage ../tools/misc/jugglinglab { };
+
   jupp = callPackage ../applications/editors/jupp { };
 
   jupyter = callPackage ../applications/editors/jupyter { };
@@ -7204,8 +7206,6 @@ in
 
   umlet = callPackage ../tools/misc/umlet { };
 
-  jugglinglab = callPackage ../tools/misc/jugglinglab { };
-
   unetbootin = callPackage ../tools/cd-dvd/unetbootin { };
 
   unfs3 = callPackage ../servers/unfs3 { };

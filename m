From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: use fetchFromRepoOrCz where appropriate
Date: Thu, 18 Apr 2019 23:16:10 +0000
Message-ID: <59858.patch.d21759842e48@nixpkgs.nixlore.dev>
In-Reply-To: <59858@nixpkgs.nixlore.dev>
References: <59858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59858/commits/d21759842e48e11c14ac656c1cafabb7c8dc429e
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/a2jmidid/default.nix             | 9 +++++----
 pkgs/applications/misc/llpp/default.nix                  | 7 +++----
 .../networking/browsers/conkeror/default.nix             | 8 ++++----
 .../git-and-tools/fast-export/default.nix                | 6 +++---
 .../version-management/git-and-tools/git2cl/default.nix  | 8 ++++----
 .../windowmaker/dockapps/alsamixer.app.nix               | 6 +++---
 pkgs/development/libraries/libtar/default.nix            | 8 ++++----
 pkgs/development/tools/analysis/smatch/default.nix       | 6 +++---
 8 files changed, 29 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/audio/a2jmidid/default.nix b/pkgs/applications/audio/a2jmidid/default.nix
index 70709ae4ac4c..897779ba8651 100644
--- a/pkgs/applications/audio/a2jmidid/default.nix
+++ b/pkgs/applications/audio/a2jmidid/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, makeWrapper, pkgconfig, alsaLib, dbus, libjack2
+{ stdenv, fetchFromRepoOrCz, fetchpatch, makeWrapper, pkgconfig, alsaLib, dbus, libjack2
 , wafHook
 , python2Packages}:
 
@@ -8,9 +8,10 @@ in stdenv.mkDerivation rec {
   name = "a2jmidid-${version}";
   version = "8";
 
-  src = fetchurl {
-    url = "https://repo.or.cz/a2jmidid.git/snapshot/7383d268c4bfe85df9f10df6351677659211d1ca.tar.gz";
-    sha256 = "06dgf5655znbvrd7fhrv8msv6zw8vk0hjqglcqkh90960mnnmwz7";
+  src = fetchFromRepoOrCz {
+    repo = "a2jmidid";
+    rev = "7383d268c4bfe85df9f10df6351677659211d1ca";
+    sha256 = "0j22la0zjixcw55x8ccfpabnv1ljl487s0b9yaj4ykrv1731wr5y";
   };
 
   nativeBuildInputs = [ pkgconfig makeWrapper wafHook ];
diff --git a/pkgs/applications/misc/llpp/default.nix b/pkgs/applications/misc/llpp/default.nix
index 5ae652d750d1..cdf656ee3484 100644
--- a/pkgs/applications/misc/llpp/default.nix
+++ b/pkgs/applications/misc/llpp/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, substituteAll, makeWrapper, fetchgit, ocaml, mupdf, libX11,
+{ stdenv, lib, substituteAll, makeWrapper, fetchFromRepoOrCz, ocaml, mupdf, libX11,
 libGLU_combined, freetype, xclip, inotify-tools, procps }:
 
 assert lib.versionAtLeast (lib.getVersion ocaml) "4.07";
@@ -7,11 +7,10 @@ stdenv.mkDerivation rec {
   name = "llpp-${version}";
   version = "30";
 
-  src = fetchgit {
-    url = "git://repo.or.cz/llpp.git";
+  src = fetchFromRepoOrCz {
+    repo = "llpp";
     rev = "v${version}";
     sha256 = "0iilpzf12hs0zky58j55l4y5dvzv7fc53nsrg324n9vka92mppvd";
-    fetchSubmodules = false;
   };
 
   patches = (substituteAll {
diff --git a/pkgs/applications/networking/browsers/conkeror/default.nix b/pkgs/applications/networking/browsers/conkeror/default.nix
index be1389c2121f..e23708b91c45 100644
--- a/pkgs/applications/networking/browsers/conkeror/default.nix
+++ b/pkgs/applications/networking/browsers/conkeror/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, fetchgit, unzip, firefox-esr, makeWrapper }:
+{ stdenv, fetchFromRepoOrCz, unzip, firefox-esr, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pkgname = "conkeror";
   version = "1.0.4";
   name = "${pkgname}-${version}";
  
-  src = fetchgit {
-    url = git://repo.or.cz/conkeror.git;
-    rev = "refs/tags/${version}";
+  src = fetchFromRepoOrCz {
+    repo = "conkeror";
+    rev = version;
     sha256 = "10c57wqybp9kcjpkb01wxq0h3vafcdb1g5kb4k8sb2zajg59afv8";
   };
 
diff --git a/pkgs/applications/version-management/git-and-tools/fast-export/default.nix b/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
index fd50febb4699..ce32f7c67094 100644
--- a/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
@@ -1,11 +1,11 @@
-{stdenv, fetchgit, mercurial, makeWrapper, subversion}:
+{stdenv, fetchFromRepoOrCz, mercurial, makeWrapper, subversion}:
 
 with stdenv.lib;
 stdenv.mkDerivation {
   name = "fast-export";
 
-  src = fetchgit {
-    url = git://repo.or.cz/fast-export.git;
+  src = fetchFromRepoOrCz {
+    repo = "fast-export";
     rev = "d202200fd9daa75cdb37d4cf067d4ca00e269535";
     sha256 = "0m4llsg9rx4sza1kf39kxsdvhi6y87a18wm5k19c5r2h3vpylwcc";
   };
diff --git a/pkgs/applications/version-management/git-and-tools/git2cl/default.nix b/pkgs/applications/version-management/git-and-tools/git2cl/default.nix
index 044800fe73a6..7766b26659a5 100644
--- a/pkgs/applications/version-management/git-and-tools/git2cl/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git2cl/default.nix
@@ -1,12 +1,12 @@
-{ fetchgit, stdenv, perl }:
+{ fetchFromRepoOrCz, stdenv, perl }:
 
 stdenv.mkDerivation {
   name = "git2cl-20080827";
 
-  src = fetchgit {
-    url = "git://repo.or.cz/git2cl.git";
+  src = fetchFromRepoOrCz {
+    repo = "git2cl";
     rev = "8373c9f74993e218a08819cbcdbab3f3564bbeba";
-    sha256 = "b0d39379640c8a12821442431e2121f7908ce1cc88ec8ec6bede218ea8c21f2f";
+    sha256 = "0bqzqal8w8fypv38xv48rkhqr47p44hiwhs22j1152hcciwr7lxh";
   };
 
   buildInputs = [ perl ];
diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/alsamixer.app.nix b/pkgs/applications/window-managers/windowmaker/dockapps/alsamixer.app.nix
index e708682e3036..0eaf89c019a6 100644
--- a/pkgs/applications/window-managers/windowmaker/dockapps/alsamixer.app.nix
+++ b/pkgs/applications/window-managers/windowmaker/dockapps/alsamixer.app.nix
@@ -1,9 +1,9 @@
-{ stdenv, fetchgit, pkgconfig, libX11, libXpm, libXext, alsaLib }:
+{ stdenv, fetchFromRepoOrCz, pkgconfig, libX11, libXpm, libXext, alsaLib }:
 
 stdenv.mkDerivation {
   name = "alsamixer.app-0.2.1";
-  src = fetchgit {
-     url = git://repo.or.cz/dockapps.git;
+  src = fetchFromRepoOrCz {
+     repo = "dockapps";
      rev = "38c74350b02f35824554ce0c4f0f251d71762040";
      sha256 = "0g9cwhlqg065fbhav4g4n16a4cqkk9jykl3y0zwbn5whhacfqyhl";
   };
diff --git a/pkgs/development/libraries/libtar/default.nix b/pkgs/development/libraries/libtar/default.nix
index f2cb879b3e07..4698617ab600 100644
--- a/pkgs/development/libraries/libtar/default.nix
+++ b/pkgs/development/libraries/libtar/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, fetchgit, fetchpatch, autoreconfHook }:
+{ stdenv, fetchFromRepoOrCz, fetchpatch, autoreconfHook }:
 
 stdenv.mkDerivation rec {
   version = "1.2.20";
   name = "libtar-${version}";
 
   # Maintenance repo for libtar (Arch Linux uses this)
-  src = fetchgit {
-    url = "git://repo.or.cz/libtar.git";
-    rev = "refs/tags/v${version}";
+  src = fetchFromRepoOrCz {
+    repo = "libtar";
+    rev = "v${version}";
     sha256 = "1pjsqnqjaqgkzf1j8m6y5h76bwprffsjjj6gk8rh2fjsha14rqn9";
   };
 
diff --git a/pkgs/development/tools/analysis/smatch/default.nix b/pkgs/development/tools/analysis/smatch/default.nix
index 9dc1e2db8c09..ba168c7c7cdb 100644
--- a/pkgs/development/tools/analysis/smatch/default.nix
+++ b/pkgs/development/tools/analysis/smatch/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, sqlite, pkgconfig, perl
+{ stdenv, fetchFromRepoOrCz, sqlite, pkgconfig, perl
 , buildllvmsparse ? true
 , buildc2xml ? true
 , llvm ? null, libxml2 ? null
@@ -10,8 +10,8 @@ assert buildc2xml -> libxml2 != null;
 stdenv.mkDerivation {
   name = "smatch-20120924";
 
-  src = fetchgit {
-    url = git://repo.or.cz/smatch.git;
+  src = fetchFromRepoOrCz {
+    repo = "smatch";
     rev = "23656e3e578b700cbf96d043f039e6341a3ba5b9";
     sha256 = "0r43qi6vryqg450fj73yjwbb7gzcgx64rhrhb3r1m6a252srijiy";
   };

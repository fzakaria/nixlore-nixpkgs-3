From: "Mitch Tishmack" <mitch.tishmack@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] htop: fix build on darwin
Date: Tue, 29 Mar 2016 03:12:22 +0000
Message-ID: <14282.patch.db6dff75bd89@nixpkgs.nixlore.dev>
In-Reply-To: <14282@nixpkgs.nixlore.dev>
References: <14282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14282/commits/db6dff75bd8905e7f7c7c679d5dc6680f65e5ae0
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/htop/default.nix | 7 +++++--
 pkgs/top-level/all-packages.nix    | 4 +++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
index 46547aa45fd9..9301107d2db9 100644
--- a/pkgs/tools/system/htop/default.nix
+++ b/pkgs/tools/system/htop/default.nix
@@ -1,4 +1,5 @@
-{ fetchurl, stdenv, ncurses }:
+{ lib, fetchurl, stdenv, ncurses,
+IOKit }:
 
 stdenv.mkDerivation rec {
   name = "htop-${version}";
@@ -9,7 +10,9 @@ stdenv.mkDerivation rec {
     url = "http://hisham.hm/htop/releases/${version}/${name}.tar.gz";
   };
 
-  buildInputs = [ ncurses ];
+  buildInputs =
+    [ ncurses ] ++
+    lib.optionals stdenv.isDarwin [ IOKit ];
 
   meta = with stdenv.lib; {
     description = "An interactive process viewer for Linux";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da6fca3a81a4..10800fbb2a71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10309,7 +10309,9 @@ let
 
   hostapd = callPackage ../os-specific/linux/hostapd { };
 
-  htop = callPackage ../tools/system/htop { };
+  htop = callPackage ../tools/system/htop {
+    inherit (darwin) IOKit;
+  };
 
   # GNU/Hurd core packages.
   gnu = recurseIntoAttrs (callPackage ../os-specific/gnu {

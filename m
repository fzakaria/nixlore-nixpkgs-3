From: "nonfreeblob" <nonfreeblob@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nethack: nethack-x11 package created
Date: Fri, 29 Jun 2018 12:54:21 +0000
Message-ID: <42766.patch.1627b6fc09ca@nixpkgs.nixlore.dev>
In-Reply-To: <42766@nixpkgs.nixlore.dev>
References: <42766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42766/commits/1627b6fc09ca9796451bde019fa0ee208ca478be
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If x11Mode is false, ncurses NetHack version will be built (nethack).
If x11Mode is true, x11 NetHack version will be built (nethack-x11).
NetHack DevTeam provide x11 version support only for Linux.
---
 pkgs/games/nethack/default.nix  | 16 ++++++++++------
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
index 1ad7565f4508..eed38592236f 100644
--- a/pkgs/games/nethack/default.nix
+++ b/pkgs/games/nethack/default.nix
@@ -1,11 +1,14 @@
-{ stdenv, lib, fetchurl, writeScript, coreutils, ncurses, gzip, flex, bison, less }:
+{ stdenv, lib, fetchurl, writeScript, coreutils, ncurses, gzip, flex, bison, less
+, x11Mode ? false, libXaw, libXext, mkfontdir
+}:
 
 let
   platform =
     if stdenv.hostPlatform.isUnix then "unix"
     else throw "Unknown platform for NetHack: ${stdenv.system}";
   unixHint =
-    /**/ if stdenv.hostPlatform.isLinux  then "linux"
+    if x11Mode then "linux-x11"
+    else if stdenv.hostPlatform.isLinux  then "linux"
     else if stdenv.hostPlatform.isDarwin then "macosx10.10"
     # We probably want something different for Darwin
     else "unix";
@@ -13,16 +16,16 @@ let
   binPath = lib.makeBinPath [ coreutils less ];
 
 in stdenv.mkDerivation {
-  name = "nethack-3.6.1";
+  name = "nethack${lib.optionalString x11Mode "-x11"}-3.6.1";
 
   src = fetchurl {
     url = "https://nethack.org/download/3.6.1/nethack-361-src.tgz";
     sha256 = "1dha0ijvxhx7c9hr0452h93x81iiqsll8bc9msdnp7xdqcfbz32b";
   };
 
-  buildInputs = [ ncurses ];
+  buildInputs = [ ncurses ] ++ lib.optionals x11Mode [ libXaw libXext ];
 
-  nativeBuildInputs = [ flex bison ];
+  nativeBuildInputs = [ flex bison ] ++ lib.optionals x11Mode [ mkfontdir ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
@@ -86,13 +89,14 @@ in stdenv.mkDerivation {
     $out/games/nethack
     EOF
     chmod +x $out/bin/nethack
+    ${lib.optionalString x11Mode "mv $out/bin/nethack $out/bin/nethack-x11"}
   '';
 
   meta = with stdenv.lib; {
     description = "Rogue-like game";
     homepage = http://nethack.org/;
     license = "nethack";
-    platforms = platforms.unix;
+    platforms = if x11Mode then platforms.linux else platforms.unix;
     maintainers = with maintainers; [ abbradar ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b284bffef495..1ea025c3ab91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19568,6 +19568,8 @@ with pkgs;
 
   nethack = callPackage ../games/nethack { };
 
+  nethack-x11 = callPackage ../games/nethack { x11Mode = true; };
+
   neverball = callPackage ../games/neverball { };
 
   nexuiz = callPackage ../games/nexuiz { };

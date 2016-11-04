From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] Remove minmay
Date: Fri, 04 Nov 2016 02:11:53 +0000
Message-ID: <20142.patch.628531a783f2@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/628531a783f2b466348a833cfdad7808b608b74c
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sources no longer exist
---
 pkgs/development/libraries/minmay/default.nix | 19 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 21 deletions(-)
 delete mode 100644 pkgs/development/libraries/minmay/default.nix

diff --git a/pkgs/development/libraries/minmay/default.nix b/pkgs/development/libraries/minmay/default.nix
deleted file mode 100644
index 4518b4dd760b..000000000000
--- a/pkgs/development/libraries/minmay/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ stdenv, fetchurl, cmake, openssl }:
-
-stdenv.mkDerivation rec {
-  name = "minmay-${version}";
-  version = "1.0.0";
-
-  src = fetchurl {
-    url = "https://github.com/mazhe/minmay/archive/1.0.0.tar.gz";
-    sha256 = "1amycxvhbd0lv6j5zsvxiwrx29jvndcy856j3b3bisys24h95zw2";
-  };
-
-  buildInputs = [ cmake openssl ];
-
-  meta = {
-    homepage = "https://github.com/mazhe/minmay";
-    license = stdenv.lib.licenses.lgpl21Plus;
-    description = "An XMPP library (forked from the iksemel project)";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 485efed5a517..62d605e2728b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8469,8 +8469,6 @@ in
 
   minizip = callPackage ../development/libraries/minizip { };
 
-  minmay = callPackage ../development/libraries/minmay { };
-
   miro = callPackage ../applications/video/miro {
     avahi = avahi.override {
       withLibdnssdCompat = true;

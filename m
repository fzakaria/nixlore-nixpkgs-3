From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portaudio: remove old version portaudioSVN
Date: Tue, 06 Dec 2016 21:38:15 +0000
Message-ID: <20953.patch.b165b5e9240d@nixpkgs.nixlore.dev>
In-Reply-To: <20953@nixpkgs.nixlore.dev>
References: <20953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20953/commits/b165b5e9240d294a4f02d066e6acc290e9a48e6e
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project is now using git and the sha for the source is wrong. Can
not find other derivations using this.
---
 .../libraries/portaudio/svn-head.nix          | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/development/libraries/portaudio/svn-head.nix

diff --git a/pkgs/development/libraries/portaudio/svn-head.nix b/pkgs/development/libraries/portaudio/svn-head.nix
deleted file mode 100644
index 12b8257084b8..000000000000
--- a/pkgs/development/libraries/portaudio/svn-head.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchsvn, alsaLib, pkgconfig }:
-
-stdenv.mkDerivation rec {
-  revision = "1788";
-  name = "portaudio-svn-r${revision}";
-
-  src = fetchsvn {
-    url = "https://subversion.assembla.com/svn/portaudio/portaudio/trunk";
-    rev = revision;
-    sha256 = "0vhiy4lkmv0flhvkbbra71z5cfr3gbh27bbfcqqdc939b4z35lsi";
-  };
-
-  buildInputs = [ alsaLib pkgconfig ];
-
-  meta = {
-    description = "Portable cross-platform Audio API";
-    homepage = http://www.portaudio.com/;
-    # Not exactly a bsd license, but alike
-    license = "BSD";
-  };
-
-  passthru = {
-    api_version = 19;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93a045522245..7f4e2caf062d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8917,8 +8917,6 @@ in
 
   portaudio = callPackage ../development/libraries/portaudio { };
 
-  portaudioSVN = callPackage ../development/libraries/portaudio/svn-head.nix { };
-
   portmidi = callPackage ../development/libraries/portmidi {};
 
   prison = callPackage ../development/libraries/prison { };

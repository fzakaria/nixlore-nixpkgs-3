From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add package: SDL_stretch-0.3.1
Date: Sat, 17 Jan 2015 17:38:07 +0000
Message-ID: <5815.patch.825f976b272d@nixpkgs.nixlore.dev>
In-Reply-To: <5815@nixpkgs.nixlore.dev>
References: <5815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5815/commits/825f976b272d833275a04236247e8fe8345616fd
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added in preparation for 3dfsb.
---
 .../libraries/SDL_stretch/default.nix         | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/SDL_stretch/default.nix

diff --git a/pkgs/development/libraries/SDL_stretch/default.nix b/pkgs/development/libraries/SDL_stretch/default.nix
new file mode 100644
index 000000000000..52c43da9d16e
--- /dev/null
+++ b/pkgs/development/libraries/SDL_stretch/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, SDL }:
+
+stdenv.mkDerivation {
+  name = "SDL_stretch-0.3.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/sdl-stretch/0.3.1/SDL_stretch-0.3.1.tar.bz2";
+    sha256 = "1mzw68sn4yxbp8429jg2h23h8xw2qjid51z1f5pdsghcn3x0pgvw";
+  };
+
+  buildInputs = [ SDL ];
+
+  meta = {
+     description = "Stretch Functions For SDL";
+     homepage = "http://sdl-stretch.sourceforge.net/";
+     license = stdenv.lib.licenses.lgpl2;
+     platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7813320b14d..261dec92aba5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6840,6 +6840,8 @@ let
 
   SDL_sound = callPackage ../development/libraries/SDL_sound { };
 
+  SDL_stretch= callPackage ../development/libraries/SDL_stretch { };
+
   SDL_ttf = callPackage ../development/libraries/SDL_ttf { };
 
   SDL2 = callPackage ../development/libraries/SDL2 {

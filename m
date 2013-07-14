From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk2: fix build on darwin
Date: Sun, 14 Jul 2013 01:53:03 +0000
Message-ID: <749.patch.2011a8b32631@nixpkgs.nixlore.dev>
In-Reply-To: <749@nixpkgs.nixlore.dev>
References: <749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/749/commits/2011a8b32631806d0a93b787b5fb8a1a6caf6dd1
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add xlibs.libXi to build inputs
---
 pkgs/development/libraries/gtk+/2.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gtk+/2.x.nix b/pkgs/development/libraries/gtk+/2.x.nix
index 8c6e76726af5..6debf2a807b3 100644
--- a/pkgs/development/libraries/gtk+/2.x.nix
+++ b/pkgs/development/libraries/gtk+/2.x.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = "-I${cairo}/include/cairo"
     + stdenv.lib.optionalString (libintlOrEmpty != []) " -lintl";
 
+  buildInputs = stdenv.lib.optional stdenv.isDarwin xlibs.libXi;
+
   nativeBuildInputs = [ perl pkgconfig gettext ];
 
   propagatedBuildInputs = with xlibs; with stdenv.lib;

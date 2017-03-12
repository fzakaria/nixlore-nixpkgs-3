From: "Alastair Pharo" <asppsa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purePackages.octave: 0.7 -> 0.9
Date: Sun, 12 Mar 2017 01:37:06 +0000
Message-ID: <23777.patch.7d681d4c8b9a@nixpkgs.nixlore.dev>
In-Reply-To: <23777@nixpkgs.nixlore.dev>
References: <23777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23777/commits/7d681d4c8b9a8274e4c71939bd627714c05f85f0
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes a compile error (see #23253)
---
 pkgs/development/pure-modules/octave/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/pure-modules/octave/default.nix b/pkgs/development/pure-modules/octave/default.nix
index 9f9527d0f025..d45387a3d05e 100644
--- a/pkgs/development/pure-modules/octave/default.nix
+++ b/pkgs/development/pure-modules/octave/default.nix
@@ -2,14 +2,16 @@
 
 stdenv.mkDerivation rec {
   baseName = "octave";
-  version = "0.7";
+  version = "0.9";
   name = "pure-${baseName}-${version}";
 
   src = fetchurl {
     url = "https://bitbucket.org/purelang/pure-lang/downloads/${name}.tar.gz";
-    sha256 = "04c1q5cjcyc5sg15ny1hn43rkphja3virw4k110cahc3piwbpsqk";
+    sha256 = "001fc2188bb128d8865fff989e6adb5588645b26e09a9999fc4bdd3c62dd3550";
   };
 
+  CPPFLAGS = "-std=c++11";
+
   buildInputs = [ pkgconfig ];
   propagatedBuildInputs = [ pure octave ];
   makeFlags = "libdir=$(out)/lib prefix=$(out)/";

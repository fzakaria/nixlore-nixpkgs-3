From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] fribidi: 0.19.7 -> 1.0.3
Date: Fri, 01 Jun 2018 16:34:25 +0000
Message-ID: <41365.patch.930db8683064@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365/commits/930db86830644bff0b0850db4acbd5c8263c50c1
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fribidi/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
index a107c9a478f2..bd1d4449967a 100644
--- a/pkgs/development/libraries/fribidi/default.nix
+++ b/pkgs/development/libraries/fribidi/default.nix
@@ -2,15 +2,16 @@
 
 stdenv.mkDerivation rec {
   name = "fribidi-${version}";
-  version = "0.19.7";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "fribidi";
     repo = "fribidi";
-    rev = version;
-    sha256 = "10q5jfch5qzrj2w4fbkr086ank66plx8hp7ra9a01irj80pbk96d";
+    rev = "v${version}";
+    sha256 = "02483nscxc695j9b92clcdf0xb7xkfjry09kqdkkhkzl3vdcj039";
   };
 
+  # FIXME: Please build with Meson after https://github.com/fribidi/fribidi/issues/79 solved
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
 
   # Configure script checks for glib, but it is only used for tests.

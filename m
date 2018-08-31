From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] navit: 5.0.1 -> 5.0.2
Date: Fri, 31 Aug 2018 14:22:49 +0000
Message-ID: <45870.patch.9cd5e292e3ad@nixpkgs.nixlore.dev>
In-Reply-To: <45870@nixpkgs.nixlore.dev>
References: <45870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45870/commits/9cd5e292e3adb6001d99cf2ff05475d77634f41a
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/navit/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
index ede20d7935be..3bb93664692d 100644
--- a/pkgs/applications/misc/navit/default.nix
+++ b/pkgs/applications/misc/navit/default.nix
@@ -18,13 +18,13 @@ assert speechdSupport -> speechd != null;
 with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "navit-${version}";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "navit-gps";
     repo = "navit";
     rev = "v${version}";
-    sha256 = "0jf2gjh2sszr5y5c2wvamfj2qggi2y5k3ynb32pak9vhf5xyl5xj";
+    sha256 = "11w85rlx612lws4s3q36li4iqib9b35v94kzf2zh9g1aphwqh2qa";
   };
 
   sample_map = fetchurl {
@@ -69,7 +69,8 @@ stdenv.mkDerivation rec {
 
   # TODO: fix upstream?
   libPath = stdenv.lib.makeLibraryPath ([ stdenv.cc.libc ] ++ buildInputs );
-  postFixup = ''
+  postFixup =
+  ''
 	  find "$out/lib" -type f -name "*.so" -exec patchelf --set-rpath $libPath {} \;
 
     wrapProgram $out/bin/navit \

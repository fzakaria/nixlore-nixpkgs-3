From: "Jared Tobin" <jared@jtobin.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urbit: 0.7.4 -> 0.8.0
Date: Tue, 23 Jul 2019 12:57:17 +0000
Message-ID: <65301.patch.d39246b9befd@nixpkgs.nixlore.dev>
In-Reply-To: <65301@nixpkgs.nixlore.dev>
References: <65301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65301/commits/d39246b9befd72fb72896b9c1fd67e9892b425a9
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 48 ++++++++++++++++++-------------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index e10fa1b06b78..84183923f74f 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -1,31 +1,31 @@
-{ stdenv, fetchFromGitHub, curl, git, gmp, libsigsegv, meson, ncurses, ninja
-, openssl, pkgconfig, re2c, zlib
-}:
+{ stdenv, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
-  name = "urbit-${version}";
-  version = "0.7.3";
+let
 
-  src = fetchFromGitHub {
-    owner = "urbit";
-    repo = "urbit";
+  pname = "urbit";
+
+  version = "0.8.0";
+
+  urbit-derivs = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
     rev = "v${version}";
-    sha256 = "192843pjzh8z55fd0x70m3l1vncmixljia3nphgn7j7x4976xkp2";
-    fetchSubmodules = true;
+    sha256 = "047x05mm23kljy9yr8fi3hg6ygiikq4ll8fy7s3k8w3z6b43y7i6";
   };
 
-  nativeBuildInputs = [ pkgconfig ninja meson ];
-  buildInputs = [ curl git gmp libsigsegv ncurses openssl re2c zlib ];
+in
 
-  postPatch = ''
-    patchShebangs .
-  '';
+  with import urbit-derivs;
+
+  urbit.overrideAttrs (_: {
+    inherit pname version;
+
+    meta = with stdenv.lib; {
+      description = "A personal server operating function";
+      homepage = https://urbit.org;
+      license = licenses.mit;
+      maintainers = with maintainers; [ jtobin ];
+      platforms = with platforms; linux ++ darwin;
+    };
+  })
 
-  meta = with stdenv.lib; {
-    description = "An operating function";
-    homepage = https://urbit.org;
-    license = licenses.mit;
-    maintainers = with maintainers; [ mudri ];
-    platforms = with platforms; linux;
-  };
-}

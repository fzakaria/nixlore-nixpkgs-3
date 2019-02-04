From: "Guillaume Bouchard" <guillaume.bouchard@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libffi: enable static build
Date: Mon, 04 Feb 2019 14:52:50 +0000
Message-ID: <55207.patch.56fa8e37a20e@nixpkgs.nixlore.dev>
In-Reply-To: <55207@nixpkgs.nixlore.dev>
References: <55207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55207/commits/56fa8e37a20e75e74039476ea355bf05a0265629
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libffi/default.nix | 6 +++++-
 pkgs/top-level/static.nix                     | 4 ++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index 384e3370ec9c..a5b581964244 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -4,6 +4,8 @@
 # libffi is used in darwin stdenv
 # we cannot run checks within it
 , doCheck ? !stdenv.isDarwin, dejagnu
+, enableStatic ? false
+, enableShared ? !enableStatic
 }:
 
 stdenv.mkDerivation rec {
@@ -49,7 +51,9 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-gcc-arch=generic" # no detection of -march= or -mtune=
     "--enable-pax_emutramp"
-  ];
+  ]
+  ++ stdenv.lib.optional enableStatic "--enable-static"
+  ++ stdenv.lib.optional (!enableShared) "--disable-shared";
 
   preCheck = ''
     # The tests use -O0 which is not compatible with -D_FORTIFY_SOURCE.
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index e6ef50e7ee95..95fca85284a0 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -143,6 +143,10 @@ in {
     enableShared = false;
     enableStatic = true;
   };
+  libffi = super.libffi.override {
+    enableStatic = true;
+    enableShared = false;
+  };
 
   darwin = super.darwin // {
     libiconv = super.darwin.libiconv.override {

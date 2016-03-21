From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capybara-webkit gem needs qt5Full
Date: Mon, 21 Mar 2016 09:08:03 +0000
Message-ID: <14100.patch.623f91c6f0f5@nixpkgs.nixlore.dev>
In-Reply-To: <14100@nixpkgs.nixlore.dev>
References: <14100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14100/commits/623f91c6f0f5c3d6ddcf2cb9850e1642da49d3b5
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index dd4ae725095d..d2cfcfd1f4f6 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -21,7 +21,7 @@
 , libiconv, postgresql, v8_3_16_14, clang, sqlite, zlib, imagemagick
 , pkgconfig , ncurses, xapian, gpgme, utillinux, fetchpatch, tzdata, icu, libffi
 , cmake, libssh2, openssl, mysql, darwin, git, perl, gecode_3, curl
-, libmsgpack
+, libmsgpack, qt5Full
 }:
 
 let
@@ -29,9 +29,13 @@ let
 in
 
 {
-  charlock_holmes = attrs: {
-    buildInputs = [ which icu zlib ];
-  };
+   capybara-webkit = attrs: {
+     buildInputs = [ qt5Full ];
+   };
+
+   capybara-webkit = attrs: {
+     buildInputs = [ qt5Full ];
+   };
 
   dep-selector-libgecode = attrs: {
     USE_SYSTEM_GECODE = true;

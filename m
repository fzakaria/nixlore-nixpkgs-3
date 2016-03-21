From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capybara-webkit: gem needs qt5Full
Date: Mon, 21 Mar 2016 10:53:48 +0000
Message-ID: <14102.patch.4873838f753c@nixpkgs.nixlore.dev>
In-Reply-To: <14102@nixpkgs.nixlore.dev>
References: <14102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14102/commits/4873838f753c1ee63b6848f400fa23a133c430b8
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index dd4ae725095d..05be9090c84a 100644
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
@@ -29,6 +29,10 @@ let
 in
 
 {
+  capybara-webkit = attrs: {
+    buildInputs = [ qt5Full ];
+  };
+
   charlock_holmes = attrs: {
     buildInputs = [ which icu zlib ];
   };

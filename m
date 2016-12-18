From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem-config: add lxc as a dependency for ruby-lxc
Date: Sun, 18 Dec 2016 18:34:13 +0000
Message-ID: <21265.patch.66c44f4a8e2a@nixpkgs.nixlore.dev>
In-Reply-To: <21265@nixpkgs.nixlore.dev>
References: <21265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21265/commits/66c44f4a8e2a942bef382d2a2993dc07a278aeee
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Güntner <code@klandest.in>
---
 pkgs/development/ruby-modules/gem-config/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index b889ae60d639..20dc23979f5a 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -21,7 +21,7 @@
 , libiconv, postgresql, v8_3_16_14, clang, sqlite, zlib, imagemagick
 , pkgconfig , ncurses, xapian, gpgme, utillinux, fetchpatch, tzdata, icu, libffi
 , cmake, libssh2, openssl, mysql, darwin, git, perl, gecode_3, curl
-, libmsgpack, qt48, libsodium, snappy, libossp_uuid
+, libmsgpack, qt48, libsodium, snappy, libossp_uuid, lxc
 }@args:
 
 let
@@ -145,6 +145,10 @@ in
     buildInputs = [ imagemagick pkgconfig which ];
   };
 
+  ruby-lxc = attrs: {
+    buildInputs = [ lxc ];
+  };
+
   ruby-terminfo = attrs: {
     buildInputs = [ ncurses ];
     buildFlags = [

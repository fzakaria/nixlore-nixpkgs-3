From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fixup: Use archive instead of git clone
Date: Thu, 15 Jan 2015 22:02:48 +0000
Message-ID: <5794.patch.f3f06fc1ccf9@nixpkgs.nixlore.dev>
In-Reply-To: <5794@nixpkgs.nixlore.dev>
References: <5794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5794/commits/f3f06fc1ccf9e8df07349483ea60f5266eba23c9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ctodo/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/ctodo/default.nix b/pkgs/applications/misc/ctodo/default.nix
index fbb1701dd226..a6cac37e8ee6 100644
--- a/pkgs/applications/misc/ctodo/default.nix
+++ b/pkgs/applications/misc/ctodo/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, cmake, fetchgit, ncurses }:
+{ stdenv, cmake, fetchurl, ncurses }:
 
 let
   version = "1.1";
@@ -6,10 +6,9 @@ in
 stdenv.mkDerivation {
   name = "ctodo-${version}";
 
-  src = fetchgit {
-    url = "https://github.com/Acolarh/ctodo.git";
-    rev = "de478f5028a1b167bfdb6dd4160d83d9ef7db839";
-    sha256 = "3a43a6237e8fe5b37ca7d5abc88c20158f2cff1f8b98762c404e6f24d4b7993e";
+  src = fetchurl {
+    url = "https://github.com/Acolarh/ctodo/archive/v1.1.tar.gz";
+    sha256 = "1sv5p1b08pp73qshakz4qy4pjglxz2pvx2cjfx52i3532hd3xcaf";
   };
 
   buildInputs = [ stdenv cmake ncurses ];

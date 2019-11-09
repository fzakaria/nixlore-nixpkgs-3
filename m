From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] fityk: apply patch to support GTK3
Date: Sat, 09 Nov 2019 23:19:40 +0000
Message-ID: <73145.patch.581426a9d743@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145/commits/581426a9d743267c846ebff3352c86a661fc2fa8
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/fityk/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/fityk/default.nix b/pkgs/applications/science/misc/fityk/default.nix
index 8d0336f58282..f8b81be07c9b 100644
--- a/pkgs/applications/science/misc/fityk/default.nix
+++ b/pkgs/applications/science/misc/fityk/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, wxGTK30, boost, lua, zlib, bzip2
-, xylib, readline, gnuplot, swig3 }:
+{ stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, wxGTK30, boost, lua, zlib
+, bzip2, xylib, readline, gnuplot, swig3 }:
 
 let
   name    = "fityk";
@@ -15,6 +15,14 @@ stdenv.mkDerivation {
     sha256 = "0kmrjjjwrh6xgw590awcd52b86kksmv6rfgih75zvpiavr1ygwsi";
   };
 
+  patches = [
+    # Allow building with GTK 3
+    (fetchpatch {
+      url = "https://salsa.debian.org/science-team/fityk/raw/67b995963dba56914d25ab3bbcd420fcba24861d/debian/patches/permit-gtk3.patch";
+      sha256 = "12by8w0gd0n8qkljn7lhlz9lhdswpkygkpszm77anrqz54hd3gqr";
+    })
+  ];
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ wxGTK30 boost lua zlib bzip2 xylib readline
     gnuplot swig3 ];

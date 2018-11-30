From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libgpiod: Use autoreconfHook
Date: Fri, 30 Nov 2018 16:27:47 +0000
Message-ID: <51287.patch.b9090bead664@nixpkgs.nixlore.dev>
In-Reply-To: <51287@nixpkgs.nixlore.dev>
References: <51287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51287/commits/b9090bead664b8cb2e720e7440fa9e294825eef1
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgpiod/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
index 605efceba1ff..e9f51ece4ab7 100644
--- a/pkgs/development/libraries/libgpiod/default.nix
+++ b/pkgs/development/libraries/libgpiod/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, autoconf, autoconf-archive, automake, libtool, pkgconfig, kmod, enable-tools ? true }:
+{ stdenv, fetchgit, autoreconfHook, autoconf-archive, pkgconfig, kmod, enable-tools ? true }:
 
 stdenv.mkDerivation rec {
   name = "libgpiod-${version}";
@@ -12,19 +12,16 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ kmod ];
   nativeBuildInputs = [
-    autoconf
     autoconf-archive
-    automake
-    libtool
     pkgconfig
+    autoreconfHook
   ];
 
-  configurePhase = ''
-    ./autogen.sh \
-      --enable-tools=${if enable-tools then "yes" else "no"} \
-      --enable-bindings-cxx \
-      --prefix="$out"
-  '';
+  configureFlags = [
+    "--enable-tools=${if enable-tools then "yes" else "no"}"
+    "--enable-bindings-cxx"
+    "--prefix=$(out)"
+  ];
 
   meta = with stdenv.lib; {
     description = "C library and tools for interacting with the linux GPIO character device";

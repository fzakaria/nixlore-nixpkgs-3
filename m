From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcgiwrap: fix build with gcc7
Date: Sat, 10 Mar 2018 17:21:30 +0000
Message-ID: <36766.patch.5df0fe9ba2ae@nixpkgs.nixlore.dev>
In-Reply-To: <36766@nixpkgs.nixlore.dev>
References: <36766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36766/commits/5df0fe9ba2ae4015c7eba259bb249e5d57da4753
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/fcgiwrap/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/fcgiwrap/default.nix b/pkgs/servers/fcgiwrap/default.nix
index 84c24e684786..f8a231a72247 100644
--- a/pkgs/servers/fcgiwrap/default.nix
+++ b/pkgs/servers/fcgiwrap/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, systemd, fcgi, autoreconfHook, pkgconfig }:
+{ stdenv, fetchurl, fetchpatch, systemd, fcgi, autoreconfHook, pkgconfig }:
 
 stdenv.mkDerivation rec {
   name = "fcgiwrap-${version}";
@@ -14,6 +14,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
   buildInputs = [ systemd fcgi ];
 
+  patches = [
+    (fetchpatch {
+      url = https://sources.debian.org/data/main/f/fcgiwrap/1.1.0-10/debian/patches/declare_cgi_error_noreturn.patch;
+      sha256 = "07mc9jb0f2kzb4pvaxk0pxlb8fjmg42n9j3im548arqzbay2cfr8";
+    })
+  ];
+
   # systemd 230 no longer has libsystemd-daemon as a separate entity from libsystemd
   postPatch = ''
     substituteInPlace configure.ac --replace libsystemd-daemon libsystemd

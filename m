From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] libvmi: Remove unnecessary dependencies
Date: Wed, 27 Jun 2018 22:44:54 +0000
Message-ID: <42683.patch.e6d5e9564787@nixpkgs.nixlore.dev>
In-Reply-To: <42683@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683/commits/e6d5e9564787c749379bebb7ca87c1779f460d9c
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvmi/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
index bbeb6cce48a6..28cfe56d59b8 100644
--- a/pkgs/development/libraries/libvmi/default.nix
+++ b/pkgs/development/libraries/libvmi/default.nix
@@ -1,11 +1,6 @@
 { stdenv,
   fetchFromGitHub,
-  which,
   autoreconfHook,
-  autoconf,
-  automake,
-  libtool,
-  yacc,
   bison,
   flex,
   glib,
@@ -28,8 +23,8 @@ stdenv.mkDerivation rec {
     sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
   };
 
-  buildInputs = [ glib which libvirt json_c ] ++ (optional xenSupport xen);
-  nativeBuildInputs = [ autoreconfHook yacc bison flex libtool autoconf automake pkgconfig ];
+  buildInputs = [ glib libvirt json_c ] ++ (optional xenSupport xen);
+  nativeBuildInputs = [ autoreconfHook bison flex pkgconfig ];
 
   configureFlags = optional (!xenSupport) "--disable-xen";
 

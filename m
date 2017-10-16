From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bgpdump: switch to autoreconfHook
Date: Mon, 16 Oct 2017 07:41:55 +0000
Message-ID: <30461.patch.869cea0329aa@nixpkgs.nixlore.dev>
In-Reply-To: <30461@nixpkgs.nixlore.dev>
References: <30461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30461/commits/869cea0329aa1d9d01b467746830a567083ccfc3
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bgpdump/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/bgpdump/default.nix b/pkgs/tools/networking/bgpdump/default.nix
index ac078a099403..55b168a21aec 100644
--- a/pkgs/tools/networking/bgpdump/default.nix
+++ b/pkgs/tools/networking/bgpdump/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchzip, autoconf, zlib, bzip2 }:
+{ stdenv, fetchzip, autoreconfHook, zlib, bzip2 }:
 
 stdenv.mkDerivation rec {
   name = "bgpdump-2017-09-29";
@@ -8,12 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "09g9vz2zc4nyzl669w1j7fxw21ifja6dxbp0xbqh6n7w3gpx2g88";
   };
 
-  buildInputs = [ autoconf zlib bzip2 ];
-  configurePhase = ''
-    autoheader
-    autoconf
-    ./configure --prefix=$out
-  '';
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ zlib bzip2 ];
 
   meta = {
     homepage = https://bitbucket.org/ripencc/bgpdump/wiki/Home;

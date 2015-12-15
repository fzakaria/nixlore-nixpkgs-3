From: "VIZGIX" <vizgix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qxt: url fix
Date: Tue, 15 Dec 2015 21:45:33 +0000
Message-ID: <11754.patch.fe29df4db040@nixpkgs.nixlore.dev>
In-Reply-To: <11754@nixpkgs.nixlore.dev>
References: <11754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11754/commits/fe29df4db0405e9379fa23b0538bb95427264b8e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated to the correct url for downloading the libqxt tar.gz file
---
 pkgs/development/libraries/qxt/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qxt/default.nix b/pkgs/development/libraries/qxt/default.nix
index 98619854c1e9..78dbe1366729 100644
--- a/pkgs/development/libraries/qxt/default.nix
+++ b/pkgs/development/libraries/qxt/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "0.6.2";
   
   src = fetchzip {
-    url = "http://dev.libqxt.org/libqxt/get/v${version}.tar.gz";
+    url = "https://bitbucket.org/libqxt/libqxt/get/v${version}.tar.gz";
     sha256 = "0zmqfn0h8cpky7wgaaxlfh0l89r9r0isi87587kaicyap7a6kxwz";
   };
 
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
       Development Frameworks, Nokia.
     '';
     license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
     maintainers = with stdenv.lib.maintainers; [ forkk ];
   };
 }

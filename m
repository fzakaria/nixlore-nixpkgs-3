From: "Nathan T.A. Lewis" <nathan@nathantalewis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spideroak: 7.1.0 -> 7.3.0
Date: Thu, 31 Jan 2019 19:19:55 +0000
Message-ID: <55010.patch.d840109de77d@nixpkgs.nixlore.dev>
In-Reply-To: <55010@nixpkgs.nixlore.dev>
References: <55010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55010/commits/d840109de77d055a51919635e3f1bf5328392d25
X-GitHub-Login: nathantalewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of version 7.3.0, Spideroak no longer supports 32 bit on Linux.
---
 pkgs/applications/networking/spideroak/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/spideroak/default.nix b/pkgs/applications/networking/spideroak/default.nix
index fdb4206d340f..88623a8867fb 100644
--- a/pkgs/applications/networking/spideroak/default.nix
+++ b/pkgs/applications/networking/spideroak/default.nix
@@ -5,15 +5,12 @@
 
 let
   arch = if stdenv.hostPlatform.system == "x86_64-linux" then "x64"
-    else if stdenv.hostPlatform.system == "i686-linux" then "x86"
     else throw "Spideroak client for: ${stdenv.hostPlatform.system} not supported!";
 
   interpreter = if stdenv.hostPlatform.system == "x86_64-linux" then "ld-linux-x86-64.so.2"
-    else if stdenv.hostPlatform.system == "i686-linux" then "ld-linux.so.2"
     else throw "Spideroak client for: ${stdenv.hostPlatform.system} not supported!";
 
-  sha256 = if stdenv.hostPlatform.system == "x86_64-linux" then "a88e5a8fe4a565ac500668bd53cf5784752d7c9253304ddce39ee7b01d078533"
-    else if stdenv.hostPlatform.system == "i686-linux" then "668f3b83a974a3877d16c8743c233a427ea0a44ab84b7f9aec19a2995db66c16"
+  sha256 = if stdenv.hostPlatform.system == "x86_64-linux" then "a54f2fd298a673602e9583b8f65d165b3e14b0645a27049e4a269074a00f5793"
     else throw "Spideroak client for: ${stdenv.hostPlatform.system} not supported!";
 
   ldpath = stdenv.lib.makeLibraryPath [
@@ -21,7 +18,7 @@ let
     libX11 libXext libXrender zlib
   ];
 
-  version = "7.1.0";
+  version = "7.3.0";
 
 in stdenv.mkDerivation {
   name = "spideroak-${version}";

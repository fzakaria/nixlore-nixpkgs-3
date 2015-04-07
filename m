From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix liboil build on Darwin
Date: Tue, 07 Apr 2015 15:30:59 +0000
Message-ID: <7242.patch.a019811e98b5@nixpkgs.nixlore.dev>
In-Reply-To: <7242@nixpkgs.nixlore.dev>
References: <7242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7242/commits/a019811e98b561d87056db647e1cd2ee1a4a8bb2
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liboil/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/liboil/default.nix b/pkgs/development/libraries/liboil/default.nix
index 66d07b547c5a..43b1f3470934 100644
--- a/pkgs/development/libraries/liboil/default.nix
+++ b/pkgs/development/libraries/liboil/default.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
   # errors
   configureFlags = stdenv.lib.optional stdenv.isDarwin "--build=x86_64";
 
+  # fixes a cast in inline asm: easier than patching
+  buildFlags = stdenv.lib.optional stdenv.isDarwin "CFLAGS=-fheinous-gnu-extensions";
+
   meta = with stdenv.lib; {
     description = "A library of simple functions that are optimized for various CPUs";
     homepage    = http://liboil.freedesktop.org;

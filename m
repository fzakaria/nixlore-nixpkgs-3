From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Disable compiler warnings in glib build for Darwin to avoid prototype errors.
Date: Sat, 25 Jan 2014 21:32:25 +0000
Message-ID: <1596.patch.a588fff57308@nixpkgs.nixlore.dev>
In-Reply-To: <1596@nixpkgs.nixlore.dev>
References: <1596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1596/commits/a588fff5730880695f8df768795bbd652351a268
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 812148c7adc6..e84dd2a3640b 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -55,7 +55,8 @@ stdenv.mkDerivation rec {
 
   preConfigure = "autoreconf -fi";
 
-  configureFlags = stdenv.lib.optional stdenv.isSunOS "--disable-modular-tests";
+  configureFlags = stdenv.lib.optional stdenv.isDarwin "--disable-compile-warnings" ++
+                   stdenv.lib.optional stdenv.isSunOS "--disable-modular-tests";
 
   CPPFLAGS = stdenv.lib.optionalString stdenv.isSunOS "-DBSD_COMP";
 

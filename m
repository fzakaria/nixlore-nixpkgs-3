From: "Sam Griffin" <sam.griffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updating bitcoin and changing source location
Date: Sun, 22 Feb 2015 19:37:48 +0000
Message-ID: <6523.patch.d9db5dbd89c7@nixpkgs.nixlore.dev>
In-Reply-To: <6523@nixpkgs.nixlore.dev>
References: <6523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6523/commits/d9db5dbd89c7844d72891007e8132f39e77eae03
X-GitHub-Login: sfultong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/bitcoin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
index a69c68f346e8..2d96100fffc8 100644
--- a/pkgs/applications/altcoins/bitcoin.nix
+++ b/pkgs/applications/altcoins/bitcoin.nix
@@ -6,11 +6,11 @@ with stdenv.lib;
 stdenv.mkDerivation rec{
 
   name = "bitcoin" + (toString (optional (!withGui) "d")) + "-" + version;
-  version = "0.9.3";
+  version = "0.10.0";
 
   src = fetchurl {
-    url = "https://github.com/bitcoin/bitcoin/archive/v${version}.tar.gz";
-    sha256 = "0a6lkfzsmqqcbz2cc0cg8dccd990b5y7qi8mw358fhfb4f1jxn9y";
+    url = "https://bitcoin.org/bin/bitcoin-core-0.10.0/bitcoin-${version}.tar.gz";
+    sha256 = "a516cf6d9f58a117607148405334b35d3178df1ba1c59229609d2bcd08d30624";
   };
 
   buildInputs = [ pkgconfig autoreconfHook openssl db48 boost zlib

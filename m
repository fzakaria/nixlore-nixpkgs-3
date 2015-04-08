From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: fix for Darwin
Date: Wed, 08 Apr 2015 05:42:23 +0000
Message-ID: <7258.patch.eab5ff59f67b@nixpkgs.nixlore.dev>
In-Reply-To: <7258@nixpkgs.nixlore.dev>
References: <7258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7258/commits/eab5ff59f67ba690894d08408a01296a9197079e
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
index db3fe3197fa5..9677cc1f1046 100644
--- a/pkgs/tools/security/tor/default.nix
+++ b/pkgs/tools/security/tor/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   # ./configure time check for any of this.
   buildInputs = [ libevent openssl zlib torsocks ];
 
-  CFLAGS = "-lgcc_s";
+  CFLAGS = stdenv.lib.optionalString (stdenv.cc.cc.isGNU or false) "-lgcc_s";
 
   # Patch 'torify' to point directly to torsocks.
   patchPhase = ''
@@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
 
     maintainers = with stdenv.lib.maintainers;
       [ phreedom doublec thoughtpolice ];
-    platforms = stdenv.lib.platforms.gnu;  # arbitrary choice
+    platforms = stdenv.lib.platforms.unix;
   };
 }

From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libupnp: 1.6.20 -> 1.6.21
Date: Tue, 20 Dec 2016 20:55:42 +0000
Message-ID: <21317.patch.4a49422d97c1@nixpkgs.nixlore.dev>
In-Reply-To: <21317@nixpkgs.nixlore.dev>
References: <21317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21317/commits/4a49422d97c14671acce4fc3efdf7c0f67160afe
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pupnp/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/pupnp/default.nix b/pkgs/development/libraries/pupnp/default.nix
index b1d2b1fd92ec..fd94c121cd15 100644
--- a/pkgs/development/libraries/pupnp/default.nix
+++ b/pkgs/development/libraries/pupnp/default.nix
@@ -1,11 +1,12 @@
-{ fetchurl, stdenv }:
+{ fetchzip, stdenv }:
 
 stdenv.mkDerivation rec {
-  name = "libupnp-1.6.20";
+  name = "libupnp-1.6.21";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/pupnp/${name}.tar.bz2";
-    sha256 = "0qrsdsb1qm85hc4jy04qph895613d148f0x1mmk6z99y3q43fdgf";
+  # TODO: use proper source, but it's not available for now.
+  src = fetchzip {
+    url = "https://sourceforge.net/code-snapshots/git/p/pu/pupnp/code.git/pupnp-code-07c03def31d7d8fc6c04646a28432a580a3b2d85.zip";
+    sha256 = "07ksfhadinaa20542gblrxi9pqz0v6y70a836hp3qr4037id4nm9";
   };
 
   hardeningDisable = [ "fortify" ];

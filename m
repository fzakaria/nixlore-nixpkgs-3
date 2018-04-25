From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quazip: 0.7.3 -> 0.7.4
Date: Wed, 25 Apr 2018 18:38:22 +0000
Message-ID: <39501.patch.13fd7792f9df@nixpkgs.nixlore.dev>
In-Reply-To: <39501@nixpkgs.nixlore.dev>
References: <39501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39501/commits/13fd7792f9dfdce01dcbacc8c7a5788e2ffde61e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quazip/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
index 8d096e18f08f..66fb37ef2df9 100644
--- a/pkgs/development/libraries/quazip/default.nix
+++ b/pkgs/development/libraries/quazip/default.nix
@@ -1,11 +1,14 @@
-{ fetchurl, stdenv, zip, zlib, qtbase, qmake }:
+{ fetchFromGitHub, stdenv, zip, zlib, qtbase, qmake }:
 
 stdenv.mkDerivation rec {
-  name = "quazip-0.7.3";
+  name = "quazip-${version}";
+  version = "0.7.4";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/quazip/${name}.tar.gz";
-    sha256 = "1db9w8ax1ki0p67a47h4cnbwfgi2di4y3k9nc3a610kffiag7m1a";
+  src = fetchFromGitHub {
+    owner = "stachenov";
+    repo = "quazip";
+    rev = version;
+    sha256 = "0chajfaf59js9yg743hd3pnah7r71mwj6jg695m164lxwzgyg602";
   };
 
   preConfigure = "cd quazip";

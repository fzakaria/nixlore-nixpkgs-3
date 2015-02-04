From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aria2: 1.18.8 -> 1.18.9
Date: Wed, 04 Feb 2015 14:56:33 +0000
Message-ID: <6142.patch.a3f0c7bff43a@nixpkgs.nixlore.dev>
In-Reply-To: <6142@nixpkgs.nixlore.dev>
References: <6142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6142/commits/a3f0c7bff43a25d8cabf9a62394b9b6ddad788ce
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/aria2/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/aria2/default.nix b/pkgs/tools/networking/aria2/default.nix
index d2c93884141b..d235c241a058 100644
--- a/pkgs/tools/networking/aria2/default.nix
+++ b/pkgs/tools/networking/aria2/default.nix
@@ -1,17 +1,20 @@
 { stdenv, fetchurl, pkgconfig, openssl, libxml2, sqlite, zlib }:
 
 stdenv.mkDerivation rec {
-  name = "aria2-1.18.8";
+  name = "aria2-${version}";
+  version = "1.18.9";
 
   src = fetchurl {
     url = "mirror://sourceforge/aria2/stable/${name}/${name}.tar.bz2";
-    sha256 = "1lpcdpkc22prkzhqrhrd6ccra6vpf2w8mla0z3jv26dqafaxif6b";
+    sha256 = "1cn4g4mcrnw67y23970a9bngl8nf2x9hh82lc59gz3xyxn8wljz2";
   };
 
   buildInputs = [ pkgconfig openssl libxml2 sqlite zlib ];
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://aria2.sourceforge.net/;
     description = "A lightweight, multi-protocol, multi-source, command-line download utility";
+    maintainers = [ maintainers.koral ];
+    license = licenses.gpl2Plus;
   };
 }

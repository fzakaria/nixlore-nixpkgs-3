From: "Kirill Boltaev" <aske@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] ocamlmod: 0.0.7 -> 0.0.8
Date: Mon, 19 Sep 2016 18:31:45 +0000
Message-ID: <18765.patch.a8da2da78000@nixpkgs.nixlore.dev>
In-Reply-To: <18765@nixpkgs.nixlore.dev>
References: <18765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18765/commits/a8da2da78000ec34dbb1023136655ad53c20cf32
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocamlmod/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocamlmod/default.nix b/pkgs/development/tools/ocaml/ocamlmod/default.nix
index 7ff73ff28dc2..19ac4701252e 100644
--- a/pkgs/development/tools/ocaml/ocamlmod/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlmod/default.nix
@@ -1,11 +1,12 @@
 {stdenv, fetchurl, ocaml, findlib}:
 
-stdenv.mkDerivation {
-  name = "ocamlmod-0.0.7";
+stdenv.mkDerivation rec {
+  name = "ocamlmod-${version}";
+  version = "0.0.8";
 
   src = fetchurl {
-    url = http://forge.ocamlcore.org/frs/download.php/1350/ocamlmod-0.0.7.tar.gz;
-    sha256 = "11kg7wh0gy492ma5c6bcjh6frv1a9lh9f26hiys2i0d1ky8s0ad3";
+    url = "http://forge.ocamlcore.org/frs/download.php/1544/${name}.tar.gz";
+    sha256 = "1w0w8lfyymvk300dv13gvhrddpcyknvyp4g2yvq2vaw7khkhjs9g";
   };
 
   buildInputs = [ocaml findlib];

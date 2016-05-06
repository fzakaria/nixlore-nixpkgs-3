From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radare2: 0.9.7 -> 0.10.2
Date: Fri, 06 May 2016 14:31:58 +0000
Message-ID: <15272.patch.c5145072deb7@nixpkgs.nixlore.dev>
In-Reply-To: <15272@nixpkgs.nixlore.dev>
References: <15272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15272/commits/c5145072deb771e80aeb22898274aaaef8cec143
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/radare2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index 7e199c29aed9..ed7a2c65ee00 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -9,16 +9,16 @@ assert useX11 -> (gtk != null && vte != null && gtkdialog != null);
 assert rubyBindings -> ruby != null;
 assert pythonBindings -> python != null;
 
-let 
+let
   optional = stdenv.lib.optional;
 in
 stdenv.mkDerivation rec {
-  version = "0.9.7";
+  version = "0.10.2";
   name = "radare2-${version}";
 
   src = fetchurl {
     url = "http://radare.org/get/${name}.tar.xz";
-    sha256 = "01sdsnbvx1qzyradj03sg24rk2bi9x58m40r0aqj8skv92c87s7l";
+    sha256 = "0fzb9ck7a7rsxi9p5hc0d6dbihd5pd9jcm5w4iikdv3bbmpwxj8v";
   };
 
 

From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] liberationsansnarrow{,_binary}: 1.07.3 -> 1.07.6
Date: Sat, 01 Dec 2018 19:25:33 +0000
Message-ID: <51331.patch.9bffc6774ebb@nixpkgs.nixlore.dev>
In-Reply-To: <51331@nixpkgs.nixlore.dev>
References: <51331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51331/commits/9bffc6774ebb1385314388684ba15a043555cfed
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/liberationsansnarrow/binary.nix  | 6 +++---
 pkgs/data/fonts/liberationsansnarrow/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/liberationsansnarrow/binary.nix b/pkgs/data/fonts/liberationsansnarrow/binary.nix
index c7afc91af84f..f95c08891c85 100644
--- a/pkgs/data/fonts/liberationsansnarrow/binary.nix
+++ b/pkgs/data/fonts/liberationsansnarrow/binary.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, liberationsansnarrow }:
 
 stdenv.mkDerivation rec {
-  version = "1.07.3";
+  version = "1.07.6";
   name = "liberationsansnarrow-${version}";
   src = fetchurl {
-    url = "https://fedorahosted.org/releases/l/i/liberation-fonts/liberation-fonts-ttf-${version}.tar.gz";
-    sha256 = "0qkr7n97jmj4q85jr20nsf6n5b48j118l9hr88vijn22ikad4wsp";
+    url = https://github.com/liberationfonts/liberation-sans-narrow/files/2579431/liberation-narrow-fonts-ttf-1.07.6.tar.gz;
+    sha256 = "18wya6l20zfjhd96xrikjfz4p58bbhdc7vr8zk4hddgpbydxhyc8";
   };
 
   phases = [ "unpackPhase" "installPhase" ];
diff --git a/pkgs/data/fonts/liberationsansnarrow/default.nix b/pkgs/data/fonts/liberationsansnarrow/default.nix
index 0027d44d9db5..4d027ffef50e 100644
--- a/pkgs/data/fonts/liberationsansnarrow/default.nix
+++ b/pkgs/data/fonts/liberationsansnarrow/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "liberationsansnarrow";
-  version = "1.07.3";
+  version = "1.07.6";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://fedorahosted.org/releases/l/i/liberation-fonts/liberation-fonts-ttf-${version}.tar.gz";
-    sha256 = "0qkr7n97jmj4q85jr20nsf6n5b48j118l9hr88vijn22ikad4wsp";
+    url = https://github.com/liberationfonts/liberation-sans-narrow/files/2579430/liberation-narrow-fonts-1.07.6.tar.gz;
+    sha256 = "1j2ilz2kb4kpl1wky3m7ak6axnlfn44anj9dhpbr1madh2682i2j";
   };
 
   buildInputs = [ fontforge pythonPackages.fonttools python ];

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] liberationsansnarrow: use fetchFromGitHub
Date: Sat, 01 Dec 2018 19:25:38 +0000
Message-ID: <51331.patch.b94f344988ca@nixpkgs.nixlore.dev>
In-Reply-To: <51331@nixpkgs.nixlore.dev>
References: <51331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51331/commits/b94f344988ca270b399ba8c3c65d166683c92f50
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/liberationsansnarrow/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/liberationsansnarrow/default.nix b/pkgs/data/fonts/liberationsansnarrow/default.nix
index b10777898a23..eb9afcdf9f96 100644
--- a/pkgs/data/fonts/liberationsansnarrow/default.nix
+++ b/pkgs/data/fonts/liberationsansnarrow/default.nix
@@ -1,13 +1,14 @@
-{stdenv, fetchurl, fontforge, pythonPackages, python}:
+{ stdenv, fetchFromGitHub, fontforge, pythonPackages, python }:
 
 stdenv.mkDerivation rec {
-  pname = "liberationsansnarrow";
+  name = "liberationsansnarrow-${version}";
   version = "1.07.6";
-  name = "${pname}-${version}";
 
-  src = fetchurl {
-    url = https://github.com/liberationfonts/liberation-sans-narrow/files/2579430/liberation-narrow-fonts-1.07.6.tar.gz;
-    sha256 = "1j2ilz2kb4kpl1wky3m7ak6axnlfn44anj9dhpbr1madh2682i2j";
+  src = fetchFromGitHub {
+    owner = "liberationfonts";
+    repo = "liberation-sans-narrow";
+    rev = version;
+    sha256 = "1qw554jbdnqkg6pjjl4cqkgsalq3398kzvww2naw30vykcz752bm";
   };
 
   buildInputs = [ fontforge pythonPackages.fonttools python ];

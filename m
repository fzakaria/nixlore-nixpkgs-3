From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] light: 0.9 -> 1.0
Date: Sat, 05 Nov 2016 17:36:51 +0000
Message-ID: <20193.patch.ca8be2e528f6@nixpkgs.nixlore.dev>
In-Reply-To: <20193@nixpkgs.nixlore.dev>
References: <20193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20193/commits/ca8be2e528f6913d1574915e377c4e9a5e6a25bb
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to version 1.0
---
 pkgs/os-specific/linux/light/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/light/default.nix b/pkgs/os-specific/linux/light/default.nix
index 5ca9f69f879a..1c44c0d78a8a 100644
--- a/pkgs/os-specific/linux/light/default.nix
+++ b/pkgs/os-specific/linux/light/default.nix
@@ -1,15 +1,18 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, help2man }:
 
 stdenv.mkDerivation rec {
-  version = "0.9";
+  version = "1.0";
   name = "light-${version}";
   src = fetchurl {
     url = "https://github.com/haikarainen/light/archive/v${version}.tar.gz";
-    sha256 = "1dnzkkg307izvw76gvzsl2vpxd2a1grxg5h82ix505rb9nnmn0d6";
+    sha256 = "974608ee42ffe85cfd23184306d56d86ec4e6f4b0518bafcb7b3330998b1af64";
   };
+  buildInputs = [ help2man ];
 
   installPhase = "mkdir -p $out/bin; cp light $out/bin/";
 
+  preFixup = "make man; mkdir -p $out/man/man1; mv light.1.gz $out/man/man1";
+
   meta = {
     description = "GNU/Linux application to control backlights";
     homepage = https://haikarainen.github.io/light/;

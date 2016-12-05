From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wp-cli: 0.24.1 -> 1.0.0
Date: Mon, 05 Dec 2016 06:27:52 +0000
Message-ID: <20910.patch.9471411a3cde@nixpkgs.nixlore.dev>
In-Reply-To: <20910@nixpkgs.nixlore.dev>
References: <20910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20910/commits/9471411a3cde9d15adc55c69b0c75bbcb44bd2fa
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wp-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/wp-cli/default.nix b/pkgs/development/tools/wp-cli/default.nix
index a116e8b73e22..30d509a5e5eb 100644
--- a/pkgs/development/tools/wp-cli/default.nix
+++ b/pkgs/development/tools/wp-cli/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, writeText, writeScript, fetchurl, php }:
 
 let
-  version = "0.24.1";
+  version = "1.0.0";
   name = "wp-cli-${version}";
 
   phpIni = writeText "wp-cli-php.ini" ''
@@ -18,12 +18,12 @@ let
 
   src = fetchurl {
     url = "https://github.com/wp-cli/wp-cli/releases/download/v${version}/${name}.phar";
-    sha256 = "027nclp8qbfr624ja6aixzcwnvb55d7dskk9l1i042bc86hmphfd";
+    sha256 = "06a80fz9na9arjdpmnislwr0121kkg11kxfqmac0axa9vkv9fjcp";
   };
 
 in stdenv.mkDerivation rec {
 
-  inherit name;
+  inherit name src;
 
   buildCommand = ''
     mkdir -p $out/bin

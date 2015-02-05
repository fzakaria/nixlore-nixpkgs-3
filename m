From: "Mike Sperber" <sperber@deinprogramm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Unbreak ADNS on Darwin.
Date: Thu, 05 Feb 2015 14:04:13 +0000
Message-ID: <6173.patch.daa1941d27ba@nixpkgs.nixlore.dev>
In-Reply-To: <6173@nixpkgs.nixlore.dev>
References: <6173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6173/commits/daa1941d27ba2a13bf66a461b35eed602ae47050
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the version number in postInstall match that of the package.
---
 pkgs/development/libraries/adns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/adns/default.nix b/pkgs/development/libraries/adns/default.nix
index fa53782fb2af..cecb8ee0a496 100644
--- a/pkgs/development/libraries/adns/default.nix
+++ b/pkgs/development/libraries/adns/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   doCheck = false;
 
   postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
-    install_name_tool -id $out/lib/libadns.so.1.3 $out/lib/libadns.so.1.3
+    install_name_tool -id $out/lib/libadns.so.1.5 $out/lib/libadns.so.1.5
   '';
 
   meta = {

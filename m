From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jackett: add ARM support
Date: Tue, 22 Oct 2019 08:09:26 +0000
Message-ID: <71643.patch.81b5e8e2dae1@nixpkgs.nixlore.dev>
In-Reply-To: <71643@nixpkgs.nixlore.dev>
References: <71643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71643/commits/81b5e8e2dae10191bbd882ab2ddb18d78de5d920
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index c5c97b514221..fc5976c2da63 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -1,12 +1,22 @@
 { lib, stdenv, fetchurl, makeWrapper, curl, icu60, openssl, zlib }:
 
-stdenv.mkDerivation rec {
+let
+  arch =
+    with stdenv.hostPlatform;
+    if isx86_64 then "AMDx64"
+    else if isAarch32 then "ARM32"
+    else if isAarch64 then "ARM64"
+    else abort "Unsupported architecture";
+in stdenv.mkDerivation rec {
   pname = "jackett";
   version = "0.11.751";
 
   src = fetchurl {
-    url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxAMDx64.tar.gz";
-    sha256 = "09y9pck35pj2g89936zallxr3hanmbgp8jc42nj2js68l0z64qz3";
+    url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.Linux${arch}.tar.gz";
+    sha256 = with stdenv.hostPlatform;
+             if isAarch64 then "1qidc8qx4jhxvls304w61pypg74m0vw22bp9hacrdd901an8fjcw"
+             else if isAarch32 then "1sgl3nxbh97xl2781m6yz3pw8j278anxkg5hczp0bk97a10g4cd7"
+             else "09y9pck35pj2g89936zallxr3hanmbgp8jc42nj2js68l0z64qz3";
   };
 
   buildInputs = [ makeWrapper ];
@@ -35,6 +45,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/Jackett/Jackett/;
     license = licenses.gpl2;
     maintainers = with maintainers; [ edwtjo nyanloutre ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }

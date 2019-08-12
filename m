From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] seadrive-daemon: fix openssl version
Date: Mon, 12 Aug 2019 20:14:47 +0000
Message-ID: <66540.patch.6146010ebb18@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/6146010ebb18a48910f726b378a00e5399cb83dd
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seadrive-daemon/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index db58d6108a36..197b9d3c1e64 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -8,7 +8,7 @@
 , curl
 , fuse
 , libsearpc
-, openssl
+, openssl_1_0_2
 , sqlite
 }:
 
@@ -44,8 +44,8 @@ in stdenv.mkDerivation rec {
 
     # seadrive-daemon looks for 'libssl.so.10' and 'libcrypto.so.10'
     mkdir $out/lib
-    ln -s ${lib.getLib openssl}/lib/libssl.so.1.0.0 $out/lib/libssl.so.10
-    ln -s ${lib.getLib openssl}/lib/libcrypto.so.1.0.0 $out/lib/libcrypto.so.10
+    ln -s ${lib.getLib openssl_1_0_2}/lib/libssl.so.1.0.0 $out/lib/libssl.so.10
+    ln -s ${lib.getLib openssl_1_0_2}/lib/libcrypto.so.1.0.0 $out/lib/libcrypto.so.10
   '';
 
   meta = with stdenv.lib; {

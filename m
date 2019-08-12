From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] seadrive-daemon: change openssl version in callPackage
Date: Mon, 12 Aug 2019 20:14:48 +0000
Message-ID: <66540.patch.13bb61d61ba1@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/13bb61d61ba1bee1ba904484d507eb65f066952b
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seadrive-daemon/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix                          | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index 197b9d3c1e64..db58d6108a36 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -8,7 +8,7 @@
 , curl
 , fuse
 , libsearpc
-, openssl_1_0_2
+, openssl
 , sqlite
 }:
 
@@ -44,8 +44,8 @@ in stdenv.mkDerivation rec {
 
     # seadrive-daemon looks for 'libssl.so.10' and 'libcrypto.so.10'
     mkdir $out/lib
-    ln -s ${lib.getLib openssl_1_0_2}/lib/libssl.so.1.0.0 $out/lib/libssl.so.10
-    ln -s ${lib.getLib openssl_1_0_2}/lib/libcrypto.so.1.0.0 $out/lib/libcrypto.so.10
+    ln -s ${lib.getLib openssl}/lib/libssl.so.1.0.0 $out/lib/libssl.so.10
+    ln -s ${lib.getLib openssl}/lib/libcrypto.so.1.0.0 $out/lib/libcrypto.so.10
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b081fc73076..e2b9d27cf5ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20620,7 +20620,9 @@ in
 
   scribusUnstable = libsForQt5.callPackage ../applications/office/scribus/unstable.nix { };
 
-  seadrive-daemon = callPackage ../applications/networking/seadrive-daemon { };
+  seadrive-daemon = callPackage ../applications/networking/seadrive-daemon {
+    openssl = openssl_1_0_2;
+  };
   
   seadrive-gui = libsForQt5.callPackage ../applications/networking/seadrive-gui { };
 

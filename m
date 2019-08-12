From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/30] seadrive-daemon: 1.0.0 -> 1.0.6
Date: Mon, 12 Aug 2019 20:14:23 +0000
Message-ID: <66540.patch.63e5e0353d6e@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/63e5e0353d6e685dde47b5d0741b82a4f2da21c2
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/seadrive-daemon/default.nix    | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index 6c30f9a1bd02..795816edb1fe 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -7,26 +7,20 @@
 # Package dependencies
 , curl
 , fuse
+, libevent
 , libsearpc
+, openssl_1_1
 , sqlite
 }:
 
-let
-  # Grab libevent-2.0 from old nixpkgs
-  # seadrive specifically looks for libevent-2.0 and fails with libevent-2.1
-  libevent-2_0-src = fetchurl {
-    url = "https://github.com/NixOS/nixpkgs/raw/3be19de8e4eba036d1c6ae81295beee1871a7fef~1/pkgs/development/libraries/libevent/default.nix";
-    sha256 = "07x7i3bsm8xngap2baivbza0fnj3jalmfq57avymzfyqy17sb2j4";
-  };
-  libevent-2_0 = callPackage libevent-2_0-src {};
-in stdenv.mkDerivation rec {
-  version = "1.0.0";
+stdenv.mkDerivation rec {
+  version = "1.0.6";
   pname = "seadrive-daemon";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://deb.seadrive.org/jessie/pool/main/s/${pname}/${pname}_${version}_amd64.deb";
-    sha256 = "09nbgcgqzxdb4f1c6dw8azvhpcap88frc64da0d49f7lrikgd49l";
+    url = "https://deb.seadrive.org/buster/pool/main/s/${pname}/${pname}_${version}_amd64.deb";
+    sha256 = "1rhh1s1627w74l2bsw6pmnid7h2rjsii2ng8qhw9wa8q6g1xc0yp";
   };
 
   unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
@@ -38,8 +32,9 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     curl
     fuse
-    libevent-2_0
+    libevent
     libsearpc
+    openssl_1_1
     sqlite
   ];
 

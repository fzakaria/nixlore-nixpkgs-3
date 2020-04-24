From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] mtxclient: 0.2.1 -> 0.3.0
Date: Fri, 24 Apr 2020 08:15:54 +0000
Message-ID: <85922.patch.6584d4fdb903@nixpkgs.nixlore.dev>
In-Reply-To: <85922@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922/commits/6584d4fdb903f79d274dd2f3178a1a630c409063
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mtxclient/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/mtxclient/default.nix b/pkgs/development/libraries/mtxclient/default.nix
index 0c6134e204f4..a8aa00624838 100644
--- a/pkgs/development/libraries/mtxclient/default.nix
+++ b/pkgs/development/libraries/mtxclient/default.nix
@@ -3,23 +3,24 @@
 , fetchpatch
 , cmake
 , pkgconfig
-, boost
+, boost17x
 , openssl
 , zlib
 , libsodium
 , olm
+, spdlog
 , nlohmann_json
 }:
 
 stdenv.mkDerivation rec {
   pname = "mtxclient";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "mtxclient";
     rev = "v${version}";
-    sha256 = "0pycznrvj57ff6gbwfn1xj943d2dr4vadl79hii1z16gn0nzxpmj";
+    sha256 = "0vf5xmn6yfi5lvskfgrdmnalvclzrapcrml92bj9qaa8vq8mfsf2";
   };
 
   cmakeFlags = [
@@ -33,7 +34,8 @@ stdenv.mkDerivation rec {
     pkgconfig
   ];
   buildInputs = [
-    boost
+    spdlog
+    boost17x
     openssl
     zlib
     libsodium

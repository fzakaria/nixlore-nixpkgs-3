From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp_ethereum: downgrade to gcc6
Date: Thu, 01 Mar 2018 09:07:41 +0000
Message-ID: <36156.patch.fda9e51184f9@nixpkgs.nixlore.dev>
In-Reply-To: <36156@nixpkgs.nixlore.dev>
References: <36156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36156/commits/fda9e51184f9677cb093e452a8ff8c81e00dbb51
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cpp-ethereum/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/cpp-ethereum/default.nix b/pkgs/applications/misc/cpp-ethereum/default.nix
index 150c900ba9fb..a61ae1934ce3 100644
--- a/pkgs/applications/misc/cpp-ethereum/default.nix
+++ b/pkgs/applications/misc/cpp-ethereum/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchFromGitHub
 , cmake
+, gcc6
 , jsoncpp
 , libjson_rpc_cpp
 , curl
@@ -27,7 +28,7 @@ stdenv.mkDerivation rec {
     sha256 = "1fxgpqhmjhpv0zzs1m3yf9h8mh25dqpa7pmcfy7f9qiqpfdr4zq9";
   };
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" extraCmakeFlags ];
+  cmakeFlags = [ extraCmakeFlags ];
 
   configurePhase = ''
     export BOOST_INCLUDEDIR=${boost.dev}/include
@@ -56,6 +57,8 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
+    # broken on gcc7, see upstream issue: https://github.com/ethereum/cpp-ethereum/issues/4867
+    gcc6
     cmake
     jsoncpp
     libjson_rpc_cpp

From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/80] Add openssl to libwebsockets cross compile
Date: Thu, 23 May 2019 20:55:24 +0000
Message-ID: <61972.patch.5a9b2a274bd8@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/5a9b2a274bd8d4abcc608274ae93ea18600aaf61
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libwebsockets/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libwebsockets/default.nix b/pkgs/development/libraries/libwebsockets/default.nix
index a66e50568f39..1b3620a2ab79 100644
--- a/pkgs/development/libraries/libwebsockets/default.nix
+++ b/pkgs/development/libraries/libwebsockets/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ openssl zlib libuv ];
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake openssl ]; # Needed natively for test key generation
   cmakeFlags = [ "-DLWS_WITH_PLUGINS=ON" ];
 
   meta = {

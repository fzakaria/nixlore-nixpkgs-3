From: "Alexei Boronine" <alexei.boronine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mbedtls: re-enable doCheck
Date: Tue, 06 Dec 2016 07:49:34 +0000
Message-ID: <20940.patch.30a8f3464bc3@nixpkgs.nixlore.dev>
In-Reply-To: <20940@nixpkgs.nixlore.dev>
References: <20940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20940/commits/30a8f3464bc3796123f142ef50fd0e66ff158f84
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mbedtls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
index c0c5716401c0..ffc893546c5d 100644
--- a/pkgs/development/libraries/mbedtls/default.nix
+++ b/pkgs/development/libraries/mbedtls/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
       done
   '';
 
-  doCheck = false;
+  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = https://tls.mbed.org/;

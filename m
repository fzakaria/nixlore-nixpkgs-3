From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! capstone: Fix pkgconfig file generation
Date: Sat, 14 Jan 2017 23:08:37 +0000
Message-ID: <21897.patch.167150192c83@nixpkgs.nixlore.dev>
In-Reply-To: <21897@nixpkgs.nixlore.dev>
References: <21897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21897/commits/167150192c8322c2cdc5f890a14b5d078e882d7d
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/capstone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
index 9c953e411a4e..64e3690eb3e6 100644
--- a/pkgs/development/libraries/capstone/default.nix
+++ b/pkgs/development/libraries/capstone/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   buildPhase = '' ./make.sh '';
   installPhase = '' env PREFIX=$out ./make.sh install '';
   
-  buildInputs = [
+  nativeBuildInputs = [
     pkgconfig
   ];
 

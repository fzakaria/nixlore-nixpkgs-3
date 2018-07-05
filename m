From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] qdigidoc: enableParallelBuilding = false
Date: Thu, 05 Jul 2018 12:43:21 +0000
Message-ID: <43068.patch.02644780d2a9@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068/commits/02644780d2a90fc533a5fab77d993a2f7dc8a26b
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/qdigidoc/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
index 2f3f08b86518..c4b35ed6c527 100644
--- a/pkgs/tools/security/qdigidoc/default.nix
+++ b/pkgs/tools/security/qdigidoc/default.nix
@@ -34,8 +34,6 @@ stdenv.mkDerivation rec {
       --prefix LD_LIBRARY_PATH : ${opensc}/lib/pkcs11/
   '';
 
-  enableParallelBuilding = true;
-
   meta = with stdenv.lib; {
     description = "Qt-based UI for signing and verifying DigiDoc documents";
     homepage = https://www.id.ee/;

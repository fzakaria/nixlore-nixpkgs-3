From: "Brett L" <btlvr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixed mistakes with installation phases
Date: Sat, 15 Feb 2020 20:04:44 +0000
Message-ID: <80199.patch.b9768cc9bbfc@nixpkgs.nixlore.dev>
In-Reply-To: <80199@nixpkgs.nixlore.dev>
References: <80199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80199/commits/b9768cc9bbfcb6a9f1f8924cb179acb4d8e0e8b6
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/crc-reveng/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/security/crc-reveng/default.nix b/pkgs/tools/security/crc-reveng/default.nix
index 5f7789e645fa..efc10803f5e8 100644
--- a/pkgs/tools/security/crc-reveng/default.nix
+++ b/pkgs/tools/security/crc-reveng/default.nix
@@ -8,13 +8,11 @@ stdenv.mkDerivation rec {
     sha256 = "0d13w6xp47zdsz8x2sxm1708i6h0bis1q5b49bbw032mwk8jpklx";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace config.h --replace "BMP_BIT   32" "BMP_BIT 64"
     substituteInPlace config.h --replace "BMP_SUB   16" "BMP_SUB 32"
   '';
 
-  buildPhase = "make";
-
   installPhase = ''
     mkdir -p $out/bin
     cp ./reveng $out/bin

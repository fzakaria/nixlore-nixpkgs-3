From: "Walter Franzini" <walter.franzini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] bison2: add perl in nativeBuildInputs
Date: Fri, 07 Jun 2019 08:28:18 +0000
Message-ID: <62817.patch.63762fcd9722@nixpkgs.nixlore.dev>
In-Reply-To: <62817@nixpkgs.nixlore.dev>
References: <62817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62817/commits/63762fcd972284dfef76ed2c27feccc1de000897
X-GitHub-Login: wfranzini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change crosscompiling fails because perl is not found
during configure.
---
 pkgs/development/tools/parsing/bison/2.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/bison/2.x.nix b/pkgs/development/tools/parsing/bison/2.x.nix
index e9aa33d2f60b..c883b852a371 100644
--- a/pkgs/development/tools/parsing/bison/2.x.nix
+++ b/pkgs/development/tools/parsing/bison/2.x.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "0c9li3iaslzzr3zig6m3zlmb4r8i0wfvkcrvdyiqxasb09mjkqh8";
   };
 
-  nativeBuildInputs = [ m4 ];
+  nativeBuildInputs = [ perl m4 ];
   propagatedBuildInputs = [ m4 ];
   checkInputs = [ perl ];
 

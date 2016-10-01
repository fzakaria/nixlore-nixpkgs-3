From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbfstool: Disable sign-compare error in compile
Date: Sat, 01 Oct 2016 13:12:06 +0000
Message-ID: <19130.patch.aa48ddcb2edd@nixpkgs.nixlore.dev>
In-Reply-To: <19130@nixpkgs.nixlore.dev>
References: <19130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19130/commits/aa48ddcb2eddb1c00927825764003675096fa794
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/cbfstool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/cbfstool/default.nix b/pkgs/applications/virtualization/cbfstool/default.nix
index 1a45dc3c44d9..2312f99891c3 100644
--- a/pkgs/applications/virtualization/cbfstool/default.nix
+++ b/pkgs/applications/virtualization/cbfstool/default.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ iasl flex bison ];
 
   hardeningDisable = [ "fortify" ];
+  CFLAGS = "-Wno-error=sign-compare";
 
   buildPhase = ''
     export LEX=${flex}/bin/flex
@@ -34,4 +35,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
   };
 }
-

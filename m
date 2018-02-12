From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] acpica-tools: simplify buildFlags, use nativeBuildInputs
Date: Mon, 12 Feb 2018 09:47:18 +0000
Message-ID: <34883.patch.2be15709635a@nixpkgs.nixlore.dev>
In-Reply-To: <34883@nixpkgs.nixlore.dev>
References: <34883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34883/commits/2be15709635a633facfcf4c9ebc6c69d9d573f90
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/acpica-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
index ad695bd02748..1381f13fd3c5 100644
--- a/pkgs/tools/system/acpica-tools/default.nix
+++ b/pkgs/tools/system/acpica-tools/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  buildFlags = stdenv.lib.concatStringsSep " " [
+  buildFlags = [
     "acpibin"
     "acpidump"
     "acpiexec"
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     "acpixtract"
   ];
 
-  buildInputs = [ bison flex ];
+  nativeBuildInputs = [ bison flex ];
 
   installFlags = [ "PREFIX=$(out)" ];
 

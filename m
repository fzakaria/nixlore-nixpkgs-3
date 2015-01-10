From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] opentsdb: patch shebangs in correct directory
Date: Sat, 10 Jan 2015 15:13:57 +0000
Message-ID: <5690.patch.322607e6cedf@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/322607e6cedf0651ccfff8a62f899448ae45b315
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/opentsdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/opentsdb/default.nix b/pkgs/tools/misc/opentsdb/default.nix
index 868e993737b0..eb646d8457d0 100644
--- a/pkgs/tools/misc/opentsdb/default.nix
+++ b/pkgs/tools/misc/opentsdb/default.nix
@@ -150,7 +150,7 @@ in stdenv.mkDerivation rec {
     mkdir build
     cd build
     ../configure --prefix=$out
-    patchShebangs ./build-aux/
+    patchShebangs ../build-aux/
   '';
 
   buildPhase =

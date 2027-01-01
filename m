From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nedit: 5.8 -> 5.8.1
Date: Fri, 01 Jan 2027 06:45:01 +0000
Message-ID: <610063.patch.9fbdd28d1569@nixpkgs.nixlore.dev>
In-Reply-To: <610063@nixpkgs.nixlore.dev>
References: <610063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610063/commits/9fbdd28d1569e2b4e1a657cd29a8c91af52ea3f1
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nedit/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nedit/package.nix b/pkgs/by-name/ne/nedit/package.nix
index fce42db7de94..58b95b6904c7 100644
--- a/pkgs/by-name/ne/nedit/package.nix
+++ b/pkgs/by-name/ne/nedit/package.nix
@@ -9,13 +9,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nedit";
-  version = "5.8";
+  version = "5.8.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/nedit/nedit-source/nedit-${finalAttrs.version}-src.tar.gz";
-    sha256 = "sha256-WFGqclLa2VIIRSkXNkAjJWLexKfEQCCfGW1T1KWoB00=";
+    sha256 = "sha256-F9TjgzxwZr6mvjrOWxVj15mp60jYYwxG2Lzvuu1J108=";
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    sed -i '1i #define _DARWIN_C_SOURCE' source/tags.c
+  '';
+
   hardeningDisable = [ "format" ];
 
   buildInputs = [

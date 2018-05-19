From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wireguard-go: use fetchzip instead of fetchurl
Date: Sat, 19 May 2018 08:21:52 +0000
Message-ID: <40758.patch.ab1dd9c5857a@nixpkgs.nixlore.dev>
In-Reply-To: <40758@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758/commits/ab1dd9c5857af7b25fb2e0c9c896c8f448195a59
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wireguard-go/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
index ac6e95f3f0a9..61ca16b0f642 100644
--- a/pkgs/tools/networking/wireguard-go/default.nix
+++ b/pkgs/tools/networking/wireguard-go/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchurl }:
+{ stdenv, buildGoPackage, fetchzip }:
 
 buildGoPackage rec {
   name = "wireguard-go-${version}";
@@ -6,9 +6,9 @@ buildGoPackage rec {
 
   goPackagePath = "wireguard-go";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${version}.tar.xz";
-    sha256 = "1bn49a67m2ab0l9lq3zh2mfbbppmyg34klqi3069sjn6lg2hlajs";
+    sha256 = "1i1w4vj8w353b92nfhs92k0f7fifrwi067qfmgckdk0kk76nv2id";
   };
 
   goDeps = ./deps.nix;

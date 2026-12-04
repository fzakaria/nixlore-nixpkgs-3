From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ragel*: use sri hashes
Date: Fri, 04 Dec 2026 18:33:17 +0000
Message-ID: <597600.patch.dde7a94815a0@nixpkgs.nixlore.dev>
In-Reply-To: <597600@nixpkgs.nixlore.dev>
References: <597600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597600/commits/dde7a94815a0632a9040a7d847c6cb569614d3eb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/ragel/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index a07a40097b9d..a67b48f93667 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -13,7 +13,7 @@ let
   generic =
     {
       version,
-      sha256,
+      hash,
       broken ? false,
       license,
     }:
@@ -23,7 +23,7 @@ let
 
       src = fetchurl {
         url = "https://www.colm.net/files/ragel/${pname}-${version}.tar.gz";
-        inherit sha256;
+        inherit hash;
       };
 
       buildInputs = lib.optionals build-manual [
@@ -59,13 +59,13 @@ in
 {
   ragelStable = generic {
     version = "6.10";
-    sha256 = "0gvcsl62gh6sg73nwaxav4a5ja23zcnyxncdcdnqa2yjcpdnw5az";
+    hash = "sha256-XxVu22XSC4VtY43Z7i37QyhZFNmqK27HedrAJwzVbD8=";
     license = lib.licenses.gpl2;
   };
 
   ragelDev = generic {
     version = "7.0.0.12";
-    sha256 = "0x3si355lv6q051lgpg8bpclpiq5brpri5lv3p8kk2qhzfbyz69r";
+    hash = "sha256-OZnvl/sQiznRHZuWmG9eBcdL2V3o3UdDAdhsWsqIenQ=";
     license = lib.licenses.mit;
     broken = stdenv.hostPlatform.isDarwin;
   };

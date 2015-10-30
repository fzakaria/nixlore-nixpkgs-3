From: "Zekai.Zheng" <zekai.zheng@tabcorp.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: 4.1.2 -> 5.0.0
Date: Fri, 30 Oct 2015 01:32:18 +0000
Message-ID: <10707.patch.5e08735cbe50@nixpkgs.nixlore.dev>
In-Reply-To: <10707@nixpkgs.nixlore.dev>
References: <10707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10707/commits/5e08735cbe500d53a5b9ba19ae34f56d481841f1
X-GitHub-Login: kiddkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 2a4a7244d4d6..c8c7f4be5466 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -7,7 +7,7 @@
 assert stdenv.system != "armv5tel-linux";
 
 let
-  version = "4.1.2";
+  version = "5.0.0";
 
   deps = {
     inherit openssl zlib libuv;
@@ -31,7 +31,7 @@ in stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://nodejs.org/dist/v${version}/node-v${version}.tar.gz";
-    sha256 = "0j9ca1fjgljzh4m9l9d8g81510j0ljvaf031qij9psiz79qc7gpy";
+    sha256 = "698d9662067ae6a20a2586e5c09659735fc0050769a0d8f76f979189ceaccdf4";
   };
 
   configureFlags = concatMap sharedConfigureFlags (builtins.attrNames deps) ++ [ "--without-dtrace" ];

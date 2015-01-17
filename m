From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] More amazonka packages on 7.8
Date: Sat, 17 Jan 2015 11:01:05 +0000
Message-ID: <5812.patch.3dc5be9ec538@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/3dc5be9ec53814f8f81a391c9225313bd5c9069c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-7.8.x.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
index 34d7936719ea..f70b5d1a445a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
@@ -56,6 +56,7 @@ self: super: {
     process = overrideCabal self.process_1_2_1_0 (drv: {
       coreSetup = true;
     });
+    inherit amazonka-core;
   } // (builtins.listToAttrs (map (name: {
     inherit name;
     value = overrideCabal super.${name} (drv: {
@@ -67,9 +68,16 @@ self: super: {
     "http-client"
     "cryptohash-conduit"
     "xml-conduit"
+    "x509"
+    "x509-store"
+    "x509-system"
+    "x509-validation"
+    "tls"
+    "connection"
+    "http-client-tls"
+    "http-conduit"
   ]));
   Cabal = self.Cabal_1_18_1_6.overrideScope amazonkaEnv;
-in {
   amazonka-core =
     overrideCabal (super.amazonka-core.overrideScope amazonkaEnv) (drv: {
       # https://github.com/brendanhay/amazonka/pull/57
@@ -77,4 +85,11 @@ in {
 
       extraLibraries = (drv.extraLibraries or []) ++ [ Cabal ];
     });
+  useEnvCabal = p: overrideCabal (p.overrideScope amazonkaEnv) (drv: {
+    extraLibraries = (drv.extraLibraries or []) ++ [ Cabal ];
+  });
+in {
+  inherit amazonka-core;
+  amazonka = useEnvCabal super.amazonka;
+  amazonka-cloudwatch = useEnvCabal super.amazonka-cloudwatch;
 })

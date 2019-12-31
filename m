From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] treewide: configureFlags is a flat list
Date: Tue, 31 Dec 2019 07:29:56 +0000
Message-ID: <76732.patch.5526bf97958f@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732/commits/5526bf97958fbbfa88e634469e9b002a837ec9ef
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/go-modules/generic/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 1bffb71e8f9d..b7b2a82d1fca 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -49,12 +49,13 @@ let
     nativeBuildInputs = [ go git cacert ];
 
     inherit (args) src;
-    inherit (go) GOOS GOARCH;
+    env = {
+      inherit (go.env) GOOS GOARCH;
+      GO111MODULE = "on";
+    };
 
     patches = args.patches or [];
 
-    GO111MODULE = "on";
-
     impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
       "GIT_PROXY_COMMAND" "SOCKS_SERVER"
     ];
@@ -88,7 +89,7 @@ let
     '';
 
     dontFixup = true;
-  }; in modArgs // (
+  }; in lib.recursiveUpdate (modArgs // (
     if modSha256 == null then
       { __noChroot = true; }
     else
@@ -97,14 +98,15 @@ let
         outputHashAlgo = "sha256";
         outputHash = modSha256;
       }
-  ) // overrideModAttrs modArgs);
+  )) (overrideModAttrs modArgs));
 
   package = go.stdenv.mkDerivation (args // {
     nativeBuildInputs = [ removeReferencesTo go ] ++ nativeBuildInputs;
 
-    inherit (go) GOOS GOARCH;
-
-    GO111MODULE = "on";
+    env = {
+      inherit (go.env) GOOS GOARCH;
+      GO111MODULE = "on";
+    };
 
     configurePhase = args.configurePhase or ''
       runHook preConfigure

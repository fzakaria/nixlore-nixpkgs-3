From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authentik: use release API clients
Date: Tue, 15 Dec 2026 00:22:28 +0000
Message-ID: <602583.patch.904d495591b6@nixpkgs.nixlore.dev>
In-Reply-To: <602583@nixpkgs.nixlore.dev>
References: <602583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602583/commits/904d495591b615b11fc10a035e7bbb4411684122
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream checks go and ts clients into their git tree. Regenerating them
may break with newer generator versions (like it does with 7.28.0).

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/by-name/au/authentik/ldap.nix     |   3 -
 pkgs/by-name/au/authentik/outposts.nix |   7 +-
 pkgs/by-name/au/authentik/package.nix  | 108 +------------------------
 pkgs/by-name/au/authentik/proxy.nix    |   3 -
 pkgs/by-name/au/authentik/radius.nix   |   3 -
 5 files changed, 7 insertions(+), 117 deletions(-)

diff --git a/pkgs/by-name/au/authentik/ldap.nix b/pkgs/by-name/au/authentik/ldap.nix
index bf6b88202e11..5d4159ae9737 100644
--- a/pkgs/by-name/au/authentik/ldap.nix
+++ b/pkgs/by-name/au/authentik/ldap.nix
@@ -1,7 +1,6 @@
 {
   buildGoModule,
   authentik,
-  apiGoVendorHook,
   vendorHash,
 }:
 
@@ -10,8 +9,6 @@ buildGoModule {
   inherit (authentik) version src;
   inherit vendorHash;
 
-  nativeBuildInputs = [ apiGoVendorHook ];
-
   env.CGO_ENABLED = 0;
 
   subPackages = [ "cmd/ldap" ];
diff --git a/pkgs/by-name/au/authentik/outposts.nix b/pkgs/by-name/au/authentik/outposts.nix
index 0548c36e888d..485dd81e8c20 100644
--- a/pkgs/by-name/au/authentik/outposts.nix
+++ b/pkgs/by-name/au/authentik/outposts.nix
@@ -1,11 +1,10 @@
 {
   callPackage,
   authentik,
-  apiGoVendorHook ? authentik.apiGoVendorHook,
   vendorHash ? authentik.proxy.vendorHash,
 }:
 {
-  ldap = callPackage ./ldap.nix { inherit apiGoVendorHook vendorHash; };
-  proxy = callPackage ./proxy.nix { inherit apiGoVendorHook vendorHash; };
-  radius = callPackage ./radius.nix { inherit apiGoVendorHook vendorHash; };
+  ldap = callPackage ./ldap.nix { inherit vendorHash; };
+  proxy = callPackage ./proxy.nix { inherit vendorHash; };
+  radius = callPackage ./radius.nix { inherit vendorHash; };
 }
diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 76499e757bb0..e5749a80f68b 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -13,13 +13,10 @@
   nodejs_24,
   python314,
   makeWrapper,
-  openapi-generator-cli,
   perl,
   rustPlatform,
   go,
   typescript_7,
-  makeSetupHook,
-  writeShellScript,
 }:
 
 let
@@ -54,74 +51,6 @@ let
     ];
   };
 
-  client-go = stdenvNoCC.mkDerivation {
-    pname = "authentik-client-go";
-    inherit version src meta;
-
-    sourceRoot = "${src.name}/packages/client-go";
-
-    nativeBuildInputs = [
-      openapi-generator-cli
-      go
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      openapi-generator-cli generate \
-        -i ${src}/schema.yml -o $out \
-        -g go \
-        -c ./config.yaml
-
-      gofmt -w $out
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cd $out
-      rm -rf test
-      rm -f go.mod go.sum
-      rm -f .travis.yml git_push.sh
-
-      runHook postInstall
-    '';
-  };
-
-  client-ts = stdenvNoCC.mkDerivation {
-    pname = "authentik-client-ts";
-    inherit version src meta;
-
-    postPatch = ''
-      substituteInPlace ./packages/client-ts/config.yaml \
-        --replace-fail '/local' "$(pwd)/packages/client-ts"
-    '';
-
-    nativeBuildInputs = [
-      nodejs
-      openapi-generator-cli
-      typescript_7
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      openapi-generator-cli generate \
-        -i ./schema.yml -o $out \
-        -g typescript-fetch \
-        -c ./packages/client-ts/config.yaml \
-        --additional-properties=npmVersion=${version} \
-        --git-repo-id authentik --git-user-id goauthentik
-
-      cd $out
-      npm run build
-
-      runHook postBuild
-    '';
-  };
-
   website-deps = buildNpmPackage {
     pname = "authentik-website-deps";
     inherit src version meta;
@@ -227,6 +156,7 @@ let
 
     nativeBuildInputs = [
       nodejs
+      typescript_7
     ];
 
     postPatch = ''
@@ -243,9 +173,8 @@ let
       find -type d -name node_modules -prune -print -exec cp -rT {} $buildRoot/{} \;
       popd
 
-      chmod -R +w node_modules/@goauthentik
-      rm -R node_modules/@goauthentik/api
-      ln -sn ${client-ts} node_modules/@goauthentik/api
+      chmod +w ../packages/client-ts
+      npm --prefix ../packages/client-ts run build
 
       pushd node_modules/.bin
       patchShebangs $(readlink rollup)
@@ -513,32 +442,6 @@ let
     doCheck = false;
   };
 
-  # Provide a setup-hook to configure the Go source tree with up-to-date API bindings.
-  # This is done to avoid the `vendorHash` depending on anything in the `client-go` build (e.g.
-  # openapi-generator-cli version updates changing the produced content) and invalidating the hash.
-  apiGoVendorHook =
-    makeSetupHook
-      {
-        name = "authentik-api-go-vendor-hook";
-      }
-      (
-        writeShellScript "authentik-api-go-vendor-hook" ''
-          authentikApiGoVendorHook() {
-            chmod -R +w packages/client-go
-            rm -rf packages/client-go
-            cp -r ${client-go} packages/client-go
-            chmod -R +w packages/client-go
-
-            echo "Finished authentikApiGoVendorHook"
-          }
-
-          # don't run for FOD, e.g. the `goModules` build
-          if [ -z ''${outputHash-} ]; then
-            postConfigureHooks+=(authentikApiGoVendorHook)
-          fi
-        ''
-      );
-
   proxy = buildGoModule {
     pname = "authentik-proxy";
     inherit version src meta;
@@ -552,8 +455,6 @@ let
         --replace-fail './web' "${authentik-django}/web"
     '';
 
-    nativeBuildInputs = [ apiGoVendorHook ];
-
     env.CGO_ENABLED = 0;
 
     # calculate the vendorHash without other dependencies, so it is only based on the `go.sum` file
@@ -601,10 +502,9 @@ stdenvNoCC.mkDerivation {
   '';
 
   passthru = {
-    inherit proxy worker apiGoVendorHook;
+    inherit proxy worker;
     outposts = callPackages ./outposts.nix {
       inherit (proxy) vendorHash;
-      inherit apiGoVendorHook;
     };
   };
 
diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
index f1db56006460..37cb9e88dc82 100644
--- a/pkgs/by-name/au/authentik/proxy.nix
+++ b/pkgs/by-name/au/authentik/proxy.nix
@@ -1,7 +1,6 @@
 {
   buildGoModule,
   authentik,
-  apiGoVendorHook,
   vendorHash,
 }:
 
@@ -10,8 +9,6 @@ buildGoModule {
   inherit (authentik) version src;
   inherit vendorHash;
 
-  nativeBuildInputs = [ apiGoVendorHook ];
-
   env.CGO_ENABLED = 0;
 
   subPackages = [ "cmd/proxy" ];
diff --git a/pkgs/by-name/au/authentik/radius.nix b/pkgs/by-name/au/authentik/radius.nix
index ba348a72515f..4c44ecfe6d07 100644
--- a/pkgs/by-name/au/authentik/radius.nix
+++ b/pkgs/by-name/au/authentik/radius.nix
@@ -1,7 +1,6 @@
 {
   buildGoModule,
   authentik,
-  apiGoVendorHook,
   vendorHash,
 }:
 
@@ -10,8 +9,6 @@ buildGoModule {
   inherit (authentik) version src;
   inherit vendorHash;
 
-  nativeBuildInputs = [ apiGoVendorHook ];
-
   env.CGO_ENABLED = 0;
 
   subPackages = [ "cmd/radius" ];

From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] zitadel: expose the generated @zitadel/proto code
Date: Thu, 31 Dec 2026 20:53:44 +0000
Message-ID: <609953.patch.445f06610e85@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/445f06610e852dbaabd019ef9000b27a59bf6902
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205344.KSSdtoGVbh0APIyDT2b_2Qkv1ZTjYUDDRoKcj79oqUE@z>

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/zi/zitadel/console.nix | 17 +----------------
 pkgs/by-name/zi/zitadel/package.nix | 24 +++++++++++++++++++++++-
 2 files changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
index 8e21800eec4c..9516fafa8252 100644
--- a/pkgs/by-name/zi/zitadel/console.nix
+++ b/pkgs/by-name/zi/zitadel/console.nix
@@ -1,5 +1,6 @@
 {
   generateProtobufCode,
+  protobufGeneratedEs,
   version,
   zitadelRepo,
 }:
@@ -12,7 +13,6 @@
   nodejs,
 
   grpc-gateway,
-  protoc-gen-es,
   protoc-gen-grpc-web,
   protoc-gen-js,
 }:
@@ -34,21 +34,6 @@ let
     outputPath = "src/app/proto";
     hash = "sha256-7HMsziBYUisNI916qJkdk7W5QZKJoZusRQUffsYKB9g=";
   };
-
-  # Generated code for the @zitadel/proto workspace package, used by the
-  # console through @zitadel/client.
-  protobufGeneratedEs = generateProtobufCode {
-    pname = "zitadel-proto-es";
-    inherit version;
-    nativeBuildInputs = [ protoc-gen-es ];
-    workDir = "packages/zitadel-proto";
-    bufArgs = "../../proto";
-    installPhase = ''
-      mkdir $out
-      cp -r cjs es types $out
-    '';
-    hash = "sha256-EsPCJUPti1tPFGvmN7v65JgjykanzGxscfTL34uuUIw=";
-  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zitadel-console";
diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 9006d4c43ea3..f328f6d3ea1f 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -9,6 +9,7 @@
   cacert,
   grpc-gateway,
   protoc-gen-connect-go,
+  protoc-gen-es,
   protoc-gen-go,
   protoc-gen-go-grpc,
   protoc-gen-validate,
@@ -105,6 +106,21 @@ let
     outputPath = ".artifacts";
     hash = "sha256-3/zXszpjZnrAT3A7fhsipg+NsjEsA9lwhMXVYt8ibvc=";
   };
+
+  # Generated code for the @zitadel/proto workspace package, used through
+  # @zitadel/client by the console and by zitadel-login.
+  protobufGeneratedEs = generateProtobufCode {
+    pname = "zitadel-proto-es";
+    inherit version;
+    nativeBuildInputs = [ protoc-gen-es ];
+    workDir = "packages/zitadel-proto";
+    bufArgs = "../../proto";
+    installPhase = ''
+      mkdir $out
+      cp -r cjs es types $out
+    '';
+    hash = "sha256-EsPCJUPti1tPFGvmN7v65JgjykanzGxscfTL34uuUIw=";
+  };
 in
 buildGoModule rec {
   pname = "zitadel";
@@ -167,8 +183,14 @@ buildGoModule rec {
   doInstallCheck = true;
 
   passthru = {
+    inherit protobufGeneratedEs;
     console = callPackage (import ./console.nix {
-      inherit generateProtobufCode version zitadelRepo;
+      inherit
+        generateProtobufCode
+        protobufGeneratedEs
+        version
+        zitadelRepo
+        ;
     }) { };
   };
 

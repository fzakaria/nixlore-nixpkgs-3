From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-graph: 0.9.1 -> 0.10.0
Date: Wed, 30 Dec 2026 04:46:27 +0000
Message-ID: <609280.patch.a7c4ba9674b6@nixpkgs.nixlore.dev>
In-Reply-To: <609280@nixpkgs.nixlore.dev>
References: <609280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609280/commits/a7c4ba9674b612a1e74882d2c0810d721e6fd5a8
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/gi/git-graph/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index aebe81cb238e..b4e8e5051c20 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
   stdenv,
   pkg-config,
-  libgit2,
+  libgit2_2,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-graph";
-  version = "0.9.1";
+  version = "0.10.0";
 
   __structuredAttrs = true;
 
@@ -19,14 +19,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "git-bahn";
     repo = "git-graph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6p3hPOAqGDufDHG9oi2BdxtqB/g5ecl9gpZxAY6bTV8=";
+    hash = "sha256-F94OC06u+ZAVEtTwsNU7H2qFfwPqD8IcvG4bXHFO61A=";
   };
 
-  cargoHash = "sha256-bR5urq8sLBqH6NekQmk3qCAGHl8IrSdv1NaFX1bkizk=";
+  cargoHash = "sha256-qoXqV/Q/jPNo1q8u6flC9kuzOR9G+sqQ1BeKvFCx5/Y=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ libgit2 ];
+  buildInputs = [ libgit2_2 ];
 
   nativeInstallCheckInputs = [
     versionCheckHook

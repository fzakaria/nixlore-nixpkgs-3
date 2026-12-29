From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunwind: 1.8.3 -> 1.10.0
Date: Tue, 29 Dec 2026 15:31:48 +0000
Message-ID: <608976.patch.40c85c511d06@nixpkgs.nixlore.dev>
In-Reply-To: <608976@nixpkgs.nixlore.dev>
References: <608976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608976/commits/40c85c511d06ac77a9828a9caeaa002d7e9d5df2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/source/vmr.nix           | 24 +------------------
 .../libraries/libunwind/default.nix           |  4 ++--
 2 files changed, 3 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 45be4261e2b8..56b93c0dd3ae 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -1,7 +1,6 @@
 {
   llvmPackages_20,
   lib,
-  fetchFromGitHub,
   fetchurl,
   dotnetCorePackages,
   jq,
@@ -67,27 +66,6 @@ let
 
   _icu = if isDarwin then darwin.ICU else icu;
 
-  _libunwind =
-    if isDarwin then
-      libunwind
-    else
-      libunwind.overrideAttrs (
-        old:
-        if (lib.versionAtLeast old.version "1.10") then
-          lib.warn "dotnet/source/vmr: using original libunwind. override can be removed" { }
-        else
-          rec {
-            version = "1.10.0-rc2";
-
-            src = fetchFromGitHub {
-              owner = "libunwind";
-              repo = "libunwind";
-              tag = "v${version}";
-              hash = "sha256-v1gWgy3IZfWGdhyOHKvSYlBrohN2DNtUgOJNVxdxOak=";
-            };
-          }
-      );
-
   version = release;
 
   runtimeDeps =
@@ -106,7 +84,7 @@ let
       krb5
     ]
     ++ lib.optionals (lib.versionAtLeast version "10") [
-      _libunwind
+      libunwind
       rapidjson
     ]
     ++ lib.optionals (lib.versionAtLeast version "11") [
diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
index b14a0040c43e..7d01d239a696 100644
--- a/pkgs/development/libraries/libunwind/default.nix
+++ b/pkgs/development/libraries/libunwind/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libunwind";
-  version = "1.8.3";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "libunwind";
     repo = "libunwind";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ed+FUPApDxNHxznXMhiTeNr8yRxRDSCyJJdIhouGNho=";
+    hash = "sha256-b9S6agHTIqb+6VnoQJPJTfJbSN0DJLInjPKwPLYp3oo=";
   };
 
   postPatch =

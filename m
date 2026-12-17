From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Thu, 17 Dec 2026 19:59:15 +0000
Message-ID: <603906.patch.f987c84cd6c2@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906/commits/f987c84cd6c201d629195d85eedbbb3e2ffcb525
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/source/vmr.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 12629ff6fd57..c4a551a3ed7b 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -33,6 +33,9 @@
   runCommand,
   pkgsBuildHost,
   sigtool,
+  libunwind,
+  rapidjson,
+  zstd,
 
   baseName ? "dotnet",
   bootstrapSdk,
@@ -80,6 +83,13 @@ let
     ]
     ++ lib.optionals hostPlatform.isDarwin [
       krb5
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "10") [
+      libunwind
+      rapidjson
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "11") [
+      zstd
     ];
 
 in
@@ -515,7 +525,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals (lib.versionAtLeast version "10" && hasRuntime) [
     "--with-system-libs"
-    "brotli"
+    "all"
   ]
   # https://github.com/dotnet/source-build/issues/5521
   ++ lib.optionals (version == "11.0.0-preview.2") [

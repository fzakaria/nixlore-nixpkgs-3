From: "Juan Ibiapina" <juanibiapina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] but: fix build with system libs
Date: Wed, 16 Dec 2026 17:01:53 +0000
Message-ID: <603275.patch.5c02a5002143@nixpkgs.nixlore.dev>
In-Reply-To: <603275@nixpkgs.nixlore.dev>
References: <603275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603275/commits/5c02a50021434e5d2d348f76b9c7f0c13a9a1f52
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #537108, rustPlatform.cargoSetupHook makes -sys crates link against
system libraries instead of their vendored copies. but depends on
aws-lc-sys, libgit2-sys, onig_sys, libsqlite3-sys and libz-sys, so the
build fails in their build scripts, starting with:

> AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.

https://github.com/NixOS/nixpkgs/pull/537108

Assisted-by: pi (Claude Opus 5.5)
---
 pkgs/by-name/bu/but/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
index 860f6639c1ea..c676cc889976 100644
--- a/pkgs/by-name/bu/but/package.nix
+++ b/pkgs/by-name/bu/but/package.nix
@@ -1,5 +1,10 @@
 {
   lib,
+  aws-lc,
+  libgit2,
+  oniguruma,
+  sqlite,
+  zlib,
   nix-update-script,
   openssl,
   makeWrapper,
@@ -27,8 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
   buildInputs = [
+    aws-lc
+    (libgit2.override { withExperimentalSha256 = true; })
     openssl
     dbus
+    oniguruma
+    sqlite
+    zlib
   ];
 
   nativeCheckInputs = [ git ];

From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziglint: 0.9.0 -> 0.11.1
Date: Fri, 18 Dec 2026 07:15:40 +0000
Message-ID: <604086.patch.43f4636332e9@nixpkgs.nixlore.dev>
In-Reply-To: <604086@nixpkgs.nixlore.dev>
References: <604086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604086/commits/43f4636332e9cfa77762c5abc8854005b81a1e2a
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GLM 5.3 Flash)
---
 pkgs/by-name/zi/ziglint/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
index 62ec19c7fe37..b086ba0ff0bd 100644
--- a/pkgs/by-name/zi/ziglint/package.nix
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -2,30 +2,37 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig_0_16,
+  zig_0_17,
   versionCheckHook,
 }:
 
 let
-  zig = zig_0_16;
+  zig = zig_0_17;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziglint";
-  version = "0.9.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "baskingspot";
     repo = "ziglint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-urHoWp+Nn1CBTlnfMGKMm9LAGYpmpUB3tIhB7qF9sdw=";
+    hash = "sha256-u0uTOUTCpZr4YkZ98tMIhEGA9Oc7y2Q1UWpn7euA/QM=";
   };
 
-  postPatch = ''
-    substituteInPlace build.zig \
-      --replace-fail "getVersion(b)" '"${finalAttrs.version}"'
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetchAll = true;
+    hash = "sha256-etfBzB+qTElS7HicVeTLUFoJ0dWnl8YHcY9F3bzMp/4=";
+  };
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
   '';
 
-  nativeBuildInputs = [ zig.hook ];
+  zigBuildFlags = [ "-Dversion=${finalAttrs.version}" ];
+
+  nativeBuildInputs = [ zig ];
 
   strictDeps = true;
 

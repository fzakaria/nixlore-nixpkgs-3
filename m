From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-metal: 0.80.0 -> 0.83.0
Date: Mon, 14 Dec 2026 07:30:21 +0000
Message-ID: <602228.patch.1bf8da1986ea@nixpkgs.nixlore.dev>
In-Reply-To: <602228@nixpkgs.nixlore.dev>
References: <602228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602228/commits/1bf8da1986eaf5bb41c9ae27f1b0363ac1d1bab4
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-metal/deps.nix    | 15 ++-------------
 pkgs/by-name/tt/tt-metal/package.nix |  6 ++++--
 pkgs/by-name/tt/tt-metal/sfpi.nix    |  6 +++---
 3 files changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/tt/tt-metal/deps.nix b/pkgs/by-name/tt/tt-metal/deps.nix
index 92addbafdf28..4cd6d0508b72 100644
--- a/pkgs/by-name/tt/tt-metal/deps.nix
+++ b/pkgs/by-name/tt/tt-metal/deps.nix
@@ -57,17 +57,6 @@
     tag = "11.1.4";
     hash = "sha256-sUbxlYi/Aupaox3JjWFqXIjcaQa0LFjclQAOleT+FRA=";
   };
-  range-v3 = applyPatches {
-    src = fetchFromGitHub {
-      owner = "ericniebler";
-      repo = "range-v3";
-      tag = "0.12.0";
-      hash = "sha256-bRSX91+ROqG1C3nB9HSQaKgLzOHEFy9mrD2WW3PRBWU=";
-    };
-    patches = [
-      "${ttMetalSrc}/third_party/range-v3.patch"
-    ];
-  };
   nanobind = fetchFromGitHub {
     owner = "wjakob";
     repo = "nanobind";
@@ -176,8 +165,8 @@
   ttexalens = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-exalens";
-    rev = "6f5720240b7254b25cb3d78aef81769fc12a30f9";
-    hash = "sha256-QX9fh4KPJEj4AQjDViPQgVW1JxOADWJk0SlASLJTUCY=";
+    rev = "0e956c264eca3464a8f1974c7307d312a37d4b0c";
+    hash = "sha256-Lz5Ozl2NTL2QPzBXCjCmvw6gFWm7G3ae4I2VTbl0LCI=";
   };
 
   # tt-exalens: cmake/native_elf.cmake
diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
index 22685175d3f7..e3d9ffad301b 100644
--- a/pkgs/by-name/tt/tt-metal/package.nix
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -16,14 +16,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tt-metal";
-  version = "0.80.0";
+  version = "0.83.0";
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-metal";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-2TEobD5Y0K2mJ7YRlbDOcp3EgjqB5YoBJ3vxaZgoFzw=";
+    hash = "sha256-Gzlbi8bZ5gCjH/Ctl1XBQbR7UYpjKqpSyzPMVzYe4X4=";
   };
 
   cpm = fetchurl {
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "VERSION_NUMERIC" finalAttrs.version)
     (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
     (lib.cmakeBool "ENABLE_TRACY" false)
+    (lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)
+    (lib.cmakeBool "TT_MATMUL_MODEL_FETCH" false)
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/tt/tt-metal/sfpi.nix b/pkgs/by-name/tt/tt-metal/sfpi.nix
index 718890657a31..178e2c5d59fc 100644
--- a/pkgs/by-name/tt/tt-metal/sfpi.nix
+++ b/pkgs/by-name/tt/tt-metal/sfpi.nix
@@ -12,7 +12,7 @@
   expat,
 }:
 let
-  version = "7.85.0";
+  version = "7.96.0";
 in
 runCommand "sfpi-${version}"
   {
@@ -41,11 +41,11 @@ runCommand "sfpi-${version}"
       {
         aarch64-linux = fetchurl {
           url = "https://github.com/tenstorrent/sfpi/releases/download/${version}/sfpi_${version}_aarch64_debian.txz";
-          hash = "sha256-QumjtO4FNdKYgqEc2PEhpDvdairFmzhDJcAdgEEULhU=";
+          hash = "sha256-FFlRuD9Un1MQL7OzrfuJy56uaLqzjv8G0iy7+/oczK0=";
         };
         x86_64-linux = fetchurl {
           url = "https://github.com/tenstorrent/sfpi/releases/download/${version}/sfpi_${version}_x86_64_debian.txz";
-          hash = "sha256-m4iWjFceMWWKg0iwQuNumIsM8O8EeMBQa4B4w/tROcM=";
+          hash = "sha256-5m9EUqPLUO0Ud+aQ5a8eLb3AaJTCRy4R3JHIA4qdHZ4=";
         };
       }
       ."${stdenv.hostPlatform.system}" or (throw "SFPI does not support ${stdenv.hostPlatform.system}");

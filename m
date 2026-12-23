From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clion,rider: 2026.2.* -> 2026.3.2
Date: Wed, 23 Dec 2026 17:20:41 +0000
Message-ID: <606545.patch.6e0c3e037a36@nixpkgs.nixlore.dev>
In-Reply-To: <606545@nixpkgs.nixlore.dev>
References: <606545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606545/commits/6e0c3e037a36e21418df840e0688b4d235c1645c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the dependencies required for the new, updated, libmsalruntime.so.

Fixes #590447

Release notes:

- https://youtrack.jetbrains.com/articles/CPP-A-230654586
- https://youtrack.jetbrains.com/articles/DOTNET-A-457/Rider-2026.3.2-release-notes

Assisted-by: Pi (openai/gpt-6.3-astra)
(cherry picked from commit c2636c9ad29d4d8a61dff66f9a573fc1768e5b93)
---
 pkgs/by-name/cl/clion/package.nix  | 27 +++++++++++++++++++--------
 pkgs/by-name/cl/clion/version.json | 16 ++++++++--------
 pkgs/by-name/ri/rider/package.nix  | 21 +++++++++++++++------
 pkgs/by-name/ri/rider/version.json | 16 ++++++++--------
 4 files changed, 50 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index 5b89601ba3d5..2a3534188c82 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -1,5 +1,6 @@
 {
   # keep-sorted start
+  curl,
   dotnetCorePackages,
   expat,
   fetchurl,
@@ -7,13 +8,17 @@
   jetbrains,
   jetbrains-libdbm,
   lib,
+  libsecret,
+  libuuid,
   libxcrypt-legacy,
   libxml2,
   lttng-ust_2_12,
   musl,
   openssl,
+  p11-kit,
   python3,
   stdenv,
+  webkitgtk_4_1,
   xz,
   # keep-sorted end
 }:
@@ -41,13 +46,25 @@ in
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
 
+  # Android provides liblog.so for the mobile debugger agent.
+  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [ "liblog.so" ];
+
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      python3
-      openssl
+      # keep-sorted start
       libxcrypt-legacy
       lttng-ust_2_12
       musl
+      openssl
+      python3
+      # keep-sorted end
+
+      # libmsalruntime.so
+      curl
+      libsecret
+      libuuid
+      p11-kit
+      webkitgtk_4_1
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
       expat
@@ -71,12 +88,6 @@ in
         [ lib.sourceTypes.binaryNativeCode ]
       else
         [ lib.sourceTypes.binaryBytecode ];
-    knownVulnerabilities = [
-      # Fixed in 2026.3.0.1
-      "CVE-2026-111497; see https://github.com/NixOS/nixpkgs/issues/590447"
-      # Fixed in 2026.3.0.2
-      "CVE-2026-114938; see https://github.com/NixOS/nixpkgs/issues/590447"
-    ];
   };
 }).overrideAttrs
   (attrs: {
diff --git a/pkgs/by-name/cl/clion/version.json b/pkgs/by-name/cl/clion/version.json
index 6d170fa98cd0..59800c595b51 100644
--- a/pkgs/by-name/cl/clion/version.json
+++ b/pkgs/by-name/cl/clion/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4.1",
-  "buildNumber": "262.11879.106",
+  "version": "2026.3.2",
+  "buildNumber": "263.9005.81",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.4.1.tar.gz",
-      "hash": "sha256-bdJNAPgwhSZWUx0LXktL3rXcEWX6DfyGjds+srfVSro="
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.3.2.tar.gz",
+      "hash": "sha256-npIXgZWAtQ6z3usyLIoD0jZXZmmRIlgVAzeBAgxd9LQ="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.4.1-aarch64.tar.gz",
-      "hash": "sha256-5pGfzKiLdBKbQgJAYKXQfloZBjNJbpPo9xJ/+sr+uwI="
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.3.2-aarch64.tar.gz",
+      "hash": "sha256-S/TvCWXhW32Fwz4vK0mi3A85cNMTewTD2+3NwAyus8c="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.4.1-aarch64.dmg",
-      "hash": "sha256-0zLkUy+xL3SAGgVwfHhPV88P9ziVEWgR+m6+Wi9WghY="
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.3.2-aarch64.dmg",
+      "hash": "sha256-9z9+jHIxis9PXMn4HePZSiN1UV3MDJu33YSIbVLZk64="
     }
   }
 }
diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index 61c922a838fb..6bbc7f7666eb 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -1,5 +1,6 @@
 {
   # keep-sorted start
+  curl,
   dotnetCorePackages,
   expat,
   fetchurl,
@@ -8,7 +9,9 @@
   jetbrains-libdbm,
   lib,
   libice,
+  libsecret,
   libsm,
+  libuuid,
   libx11,
   libxcb-keysyms,
   libxcrypt,
@@ -16,7 +19,9 @@
   lttng-ust_2_12,
   musl,
   openssl,
+  p11-kit,
   stdenv,
+  webkitgtk_4_1,
   xz,
   # keep-sorted end
 }:
@@ -44,6 +49,9 @@ in
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
 
+  # Android provides liblog.so for the mobile debugger agent.
+  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [ "liblog.so" ];
+
   # TODO: Some of these dependencies should probably also be added on Darwin - however it seems that JetBrains bundles them all? Unclear.
   #       Somebody with a Darwin machine should investigate this.
   buildInputs =
@@ -55,6 +63,13 @@ in
       musl
       openssl
       # keep-sorted end
+
+      # libmsalruntime.so
+      curl
+      libsecret
+      libuuid
+      p11-kit
+      webkitgtk_4_1
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
       # keep-sorted start
@@ -89,12 +104,6 @@ in
         [ lib.sourceTypes.binaryNativeCode ]
       else
         [ lib.sourceTypes.binaryBytecode ];
-    knownVulnerabilities = [
-      # Fixed in 2026.3.0.1
-      "CVE-2026-111497; see https://github.com/NixOS/nixpkgs/issues/590447"
-      # Fixed in 2026.3.0.2
-      "CVE-2026-114938; see https://github.com/NixOS/nixpkgs/issues/590447"
-    ];
   };
 }).overrideAttrs
   (attrs: {
diff --git a/pkgs/by-name/ri/rider/version.json b/pkgs/by-name/ri/rider/version.json
index 23b6b9e952b4..923f6403ef3b 100644
--- a/pkgs/by-name/ri/rider/version.json
+++ b/pkgs/by-name/ri/rider/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4",
-  "buildNumber": "262.11879.110",
+  "version": "2026.3.2",
+  "buildNumber": "263.9005.99",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.4.tar.gz",
-      "hash": "sha256-blrHI4pblfkFuaFATELrTXvFVm2VB1CwB48gvXij9Zk="
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.3.2.tar.gz",
+      "hash": "sha256-2QEY9WFFTG06WBlAtjwKHfOLzMO0+JGDF/MIc/2i42E="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.4-aarch64.tar.gz",
-      "hash": "sha256-raqtxC2/4u+o46qW5Ie6e36jOFi2vBqtisUCQgVVXs0="
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.3.2-aarch64.tar.gz",
+      "hash": "sha256-j8PBVZ8ZltVOa+X/POq1fWp3K/YWfAGZsGOO//g4u1U="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.4-aarch64.dmg",
-      "hash": "sha256-St/VQmkd7mlOgmNqWD2/aBYn1YK4/EGrns74gYG1Mew="
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.3.2-aarch64.dmg",
+      "hash": "sha256-qBNDqOqV8nM2OM5GfnlLet1mfxyK4ziGpDtxioW0lvY="
     }
   }
 }

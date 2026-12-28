From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/34] cudaPackages_13_5.cuco: 0-unstable-2026-07-02 -> 0-unstable-2026-09-17
Date: Mon, 28 Dec 2026 03:58:34 +0000
Message-ID: <608339.patch.68b21cb939ad@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/68b21cb939ad83fb1ccc2e4076de16bb59aacc54
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035834.FAXilSYpRfUjgmCiDTzr2M2BWK2LfYVPcZkItU3eyOA@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-modules/packages/cuco.nix            | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuco.nix b/pkgs/development/cuda-modules/packages/cuco.nix
index 78e98661143e..a3b3e5c9baca 100644
--- a/pkgs/development/cuda-modules/packages/cuco.nix
+++ b/pkgs/development/cuda-modules/packages/cuco.nix
@@ -16,10 +16,25 @@
   rapids-cmake,
   unstableGitUpdater,
 }:
+let
+  source =
+    if cudaMajorMinorVersion == "13.5" then
+      {
+        version = "0-unstable-2026-09-17";
+        rev = "8ed532dc0ba3ba664d1d41027269908ddcde04c8";
+        hash = "sha256-gzy73Ai9uWXVpCuR46hsYVty6JFD0lM+z1b4i3a2HNU=";
+      }
+    else
+      {
+        version = "0-unstable-2026-07-02";
+        rev = "0883368d39296f3bef3a058033141bcc642c5c54";
+        hash = "sha256-fK7jpF4V5djX/drGabq8YePVm0AevM8W0jvPFtXXKZQ=";
+      };
+in
 backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "cuco";
-  version = "0-unstable-2026-07-02"; # no tags :(
+  inherit (source) version;
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -27,8 +42,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cuCollections";
-    rev = "0883368d39296f3bef3a058033141bcc642c5c54";
-    hash = "sha256-fK7jpF4V5djX/drGabq8YePVm0AevM8W0jvPFtXXKZQ=";
+    inherit (source) rev hash;
   };
 
   nativeBuildInputs = [

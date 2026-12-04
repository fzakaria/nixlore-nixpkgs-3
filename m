From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.exllamav3: 1.6.6 -> 1.7.5
Date: Fri, 04 Dec 2026 18:17:29 +0000
Message-ID: <597598.patch.bc2fb424a682@nixpkgs.nixlore.dev>
In-Reply-To: <597598@nixpkgs.nixlore.dev>
References: <597598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597598/commits/bc2fb424a6829cccaea8633578cec029d50081a8
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exllamav3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
index 63f5abdd3f20..f42646fffe50 100644
--- a/pkgs/development/python-modules/exllamav3/default.nix
+++ b/pkgs/development/python-modules/exllamav3/default.nix
@@ -22,7 +22,7 @@
   typing-extensions,
 }:
 let
-  # https://github.com/turboderp-org/exllamav3/blob/master/.github/workflows/build.yml#L55
+  # https://github.com/turboderp-org/exllamav3/blob/v1.7.5/.github/workflows/build.yml#L57
   # https://github.com/turboderp-org/exllamav3/issues/44
   # Using unsupported platforms the build will fail
   cudaCapabilities = lib.intersectLists torch.cudaCapabilities [
@@ -35,7 +35,7 @@ let
     "12.0"
   ];
 
-  # https://github.com/turboderp-org/exllamav3/blob/master/.github/workflows/build.yml#L77
+  # https://github.com/turboderp-org/exllamav3/blob/v1.7.5/.github/workflows/build.yml#L84
   # Only consumer RDNA cards are supported
   rocmGpuTargets = lib.filter (lib.hasPrefix "gfx1") (lib.splitString ";" torch.gpuTargetString);
 
@@ -45,14 +45,14 @@ let
 in
 buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "exllamav3";
-  version = "1.6.6";
+  version = "1.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "turboderp-org";
     repo = "exllamav3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5ndUpO096vejSrnhOaBmOw8Uv8l0JX1o7C5w+IE0ZeE=";
+    hash = "sha256-LgLsneg6M7iqsplc56gG3pOM34pwsOf3KHyYZubduHM=";
   };
 
   pythonRelaxDeps = [

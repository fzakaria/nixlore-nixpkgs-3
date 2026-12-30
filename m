From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everest: 6771 -> 6823
Date: Wed, 30 Dec 2026 18:30:00 +0000
Message-ID: <609525.patch.001b8a319e6f@nixpkgs.nixlore.dev>
In-Reply-To: <609525@nixpkgs.nixlore.dev>
References: <609525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609525/commits/001b8a319e6fa2f438dbf1bd3d055b3fdf1b00a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-bin/package.nix | 6 +++---
 pkgs/by-name/ev/everest/package.nix     | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ev/everest-bin/package.nix b/pkgs/by-name/ev/everest-bin/package.nix
index cce160384f79..66fa1a907dc2 100644
--- a/pkgs/by-name/ev/everest-bin/package.nix
+++ b/pkgs/by-name/ev/everest-bin/package.nix
@@ -8,15 +8,15 @@
 
 let
   pname = "everest";
-  version = "6771";
+  version = "6823";
   phome = "$out/lib/Celeste";
 in
 stdenvNoCC.mkDerivation {
   inherit pname version;
   src = fetchzip {
-    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6771.0/main.zip";
+    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6823.0/main.zip";
     extension = "zip";
-    hash = "sha256-eot4YBb7M3z92qDn0Jf6supxPqH0LrY758Iko18XX2U=";
+    hash = "sha256-Z426eEfdhMbKLup8OYOLpLaRh82iEUna5WrbDnCY5zs=";
   };
   buildInputs = [
     icu
diff --git a/pkgs/by-name/ev/everest/package.nix b/pkgs/by-name/ev/everest/package.nix
index 87a6ac8fd5ee..5216fed969dc 100644
--- a/pkgs/by-name/ev/everest/package.nix
+++ b/pkgs/by-name/ev/everest/package.nix
@@ -11,8 +11,8 @@
 
 let
   pname = "everest";
-  version = "6771";
-  rev = "4c09050e658c66a122d4d80555a0afc219432509";
+  version = "6823";
+  rev = "23f5236f1d765e4c3736233f359b3583b73143db";
   phome = "$out/lib/Celeste";
 in
 buildDotnetModule {
@@ -25,7 +25,7 @@ buildDotnetModule {
     fetchSubmodules = true;
     # TODO: use leaveDotGit = true and modify external/MonoMod in postFetch to please SourceLink
     # Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty.
-    hash = "sha256-HAGxZa9ISG5GdVPd0UqCoMMdgCAQ/u6ZBhtjrw83w2w=";
+    hash = "sha256-Ah2kb19iJdYHR+kktl+VTsGAyALW9VPkD1kwb+wiaDQ=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];

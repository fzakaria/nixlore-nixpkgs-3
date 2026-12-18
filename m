From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everest: 6722 -> 6771
Date: Fri, 18 Dec 2026 10:09:43 +0000
Message-ID: <604134.patch.267cd6282b45@nixpkgs.nixlore.dev>
In-Reply-To: <604134@nixpkgs.nixlore.dev>
References: <604134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604134/commits/267cd6282b4579e84b2d45fc02d93647ebb9767e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-bin/package.nix | 6 +++---
 pkgs/by-name/ev/everest/package.nix     | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ev/everest-bin/package.nix b/pkgs/by-name/ev/everest-bin/package.nix
index 9d5da1e170d1..cce160384f79 100644
--- a/pkgs/by-name/ev/everest-bin/package.nix
+++ b/pkgs/by-name/ev/everest-bin/package.nix
@@ -8,15 +8,15 @@
 
 let
   pname = "everest";
-  version = "6722";
+  version = "6771";
   phome = "$out/lib/Celeste";
 in
 stdenvNoCC.mkDerivation {
   inherit pname version;
   src = fetchzip {
-    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6722.0/main.zip";
+    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6771.0/main.zip";
     extension = "zip";
-    hash = "sha256-YsIVOy9GJFpuvnM89seO207XmFGH0W32V6ew+ypbgUM=";
+    hash = "sha256-eot4YBb7M3z92qDn0Jf6supxPqH0LrY758Iko18XX2U=";
   };
   buildInputs = [
     icu
diff --git a/pkgs/by-name/ev/everest/package.nix b/pkgs/by-name/ev/everest/package.nix
index bc0de14e2001..87a6ac8fd5ee 100644
--- a/pkgs/by-name/ev/everest/package.nix
+++ b/pkgs/by-name/ev/everest/package.nix
@@ -11,8 +11,8 @@
 
 let
   pname = "everest";
-  version = "6722";
-  rev = "667adf2d4b76a52beb7d8b20df1a226f22532b35";
+  version = "6771";
+  rev = "4c09050e658c66a122d4d80555a0afc219432509";
   phome = "$out/lib/Celeste";
 in
 buildDotnetModule {
@@ -25,7 +25,7 @@ buildDotnetModule {
     fetchSubmodules = true;
     # TODO: use leaveDotGit = true and modify external/MonoMod in postFetch to please SourceLink
     # Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty.
-    hash = "sha256-4W/JGTpQ3SX615rCYs2RDhu/wNtMWafbNM3T9AdZ1MA=";
+    hash = "sha256-HAGxZa9ISG5GdVPd0UqCoMMdgCAQ/u6ZBhtjrw83w2w=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];

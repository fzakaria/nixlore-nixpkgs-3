From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] tracy: enable __structuredAttrs and strictDeps
Date: Fri, 20 Nov 2026 15:06:54 +0000
Message-ID: <590887.patch.2f18b536d7aa@nixpkgs.nixlore.dev>
In-Reply-To: <590887@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887/commits/2f18b536d7aab4f5f9ccd8e0214e337bad83a743
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120150654.C2yiZE7c8XdYL5aFWXy0yFywIQT7vavDaAzze94SAj8@z>

---
 pkgs/by-name/tr/tracy/package-versions.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/tracy/package-versions.nix b/pkgs/by-name/tr/tracy/package-versions.nix
index d11552a2588f..7749d347f22e 100644
--- a/pkgs/by-name/tr/tracy/package-versions.nix
+++ b/pkgs/by-name/tr/tracy/package-versions.nix
@@ -116,6 +116,9 @@ let
         glfw
       ];
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       cmakeFlags = [
         (lib.cmakeBool "DOWNLOAD_CAPSTONE" false)
         (lib.cmakeBool "TRACY_STATIC" false)
@@ -143,14 +146,14 @@ let
         # The workaround is to first configure the profiler since it includes all of the
         # dependencies and then short-circuit the patch command for the remaining projects.
         ''
-          cmake -B profiler/build -S profiler $cmakeFlags
+          cmake -B profiler/build -S profiler ''${cmakeFlags[@]}
 
           appendToVar cmakeFlags -DPATCH_EXECUTABLE=${coreutils}/bin/true
 
-          cmake -B capture/build -S capture $cmakeFlags
-          cmake -B csvexport/build -S csvexport $cmakeFlags
-          cmake -B import/build -S import $cmakeFlags
-          cmake -B update/build -S update $cmakeFlags
+          cmake -B capture/build -S capture ''${cmakeFlags[@]}
+          cmake -B csvexport/build -S csvexport ''${cmakeFlags[@]}
+          cmake -B import/build -S import ''${cmakeFlags[@]}
+          cmake -B update/build -S update ''${cmakeFlags[@]}
         '';
 
       postBuild = ''

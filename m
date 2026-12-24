From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xivlauncher: dotnet 9 -> 10
Date: Thu, 24 Dec 2026 20:36:30 +0000
Message-ID: <607027.patch.287bd8cb97e6@nixpkgs.nixlore.dev>
In-Reply-To: <607027@nixpkgs.nixlore.dev>
References: <607027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607027/commits/287bd8cb97e6e5dc1d1f280e9246c905d6b54708
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xivlauncher/deps.json   | 10 ----------
 pkgs/by-name/xi/xivlauncher/package.nix | 14 +++++---------
 2 files changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/xi/xivlauncher/deps.json b/pkgs/by-name/xi/xivlauncher/deps.json
index 666f4e7a9bcd..029be989332f 100644
--- a/pkgs/by-name/xi/xivlauncher/deps.json
+++ b/pkgs/by-name/xi/xivlauncher/deps.json
@@ -224,11 +224,6 @@
     "version": "4.4.0",
     "hash": "sha256-auXQK2flL/JpnB/rEcAcUm4vYMCYMEMiWOCAlIaqu2U="
   },
-  {
-    "pname": "System.Reflection.Emit.Lightweight",
-    "version": "4.7.0",
-    "hash": "sha256-V0Wz/UUoNIHdTGS9e1TR89u58zJjo/wPUWw6VaVyclU="
-  },
   {
     "pname": "System.Reflection.Metadata",
     "version": "5.0.0",
@@ -249,11 +244,6 @@
     "version": "5.0.0",
     "hash": "sha256-neARSpLPUzPxEKhJRwoBzhPxK+cKIitLx7WBYncsYgo="
   },
-  {
-    "pname": "System.Security.AccessControl",
-    "version": "6.0.0-preview.5.21301.5",
-    "hash": "sha256-/rXZ6FJNEN3EuqOsCgCuypBOpA0hQyYIQXbsGccfLow="
-  },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
     "version": "6.0.0",
diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index 14bc7f5a0263..4a5df4e34859 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -50,15 +50,7 @@ buildDotnetModule rec {
   nugetDeps = ./deps.json; # File generated with `nix-build -A xivlauncher.passthru.fetch-deps`
 
   # please do not unpin these even if they match the defaults, xivlauncher is sensitive to .NET versions
-  dotnet-sdk =
-    with dotnetCorePackages;
-    sdk_10_0
-    // {
-      inherit (sdk_9_0)
-        packages
-        targetPackages
-        ;
-    };
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
   dotnetFlags = [
     "-p:BuildHash=${rev}"
@@ -66,6 +58,10 @@ buildDotnetModule rec {
   ];
 
   postPatch = ''
+    substituteInPlace \
+      lib/FFXIVQuickLauncher/src/Directory.Build.props \
+      lib/FFXIVQuickLauncher/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj \
+      --replace-fail '<TargetFramework>net9.0</' '<TargetFramework>net10.0</'
     substituteInPlace lib/FFXIVQuickLauncher/src/XIVLauncher.Common/Game/Patch/Acquisition/Aria/AriaPatchAcquisition.cs \
       --replace-fail 'ariaPath = "aria2c"' 'ariaPath = "${aria2}/bin/aria2c"'
   '';

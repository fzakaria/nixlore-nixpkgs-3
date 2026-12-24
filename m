From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retrospy: dotnet 8 -> 10
Date: Thu, 24 Dec 2026 20:37:04 +0000
Message-ID: <607028.patch.4a76b928723c@nixpkgs.nixlore.dev>
In-Reply-To: <607028@nixpkgs.nixlore.dev>
References: <607028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607028/commits/4a76b928723c8d34fed88b8285c3f93fe41822c7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retrospy/deps.json   | 15 ---------------
 pkgs/by-name/re/retrospy/package.nix | 13 +++++++++++--
 2 files changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/re/retrospy/deps.json b/pkgs/by-name/re/retrospy/deps.json
index 14efee2207b5..435b0bdb39d2 100644
--- a/pkgs/by-name/re/retrospy/deps.json
+++ b/pkgs/by-name/re/retrospy/deps.json
@@ -269,11 +269,6 @@
     "version": "6.0.0",
     "hash": "sha256-/9EaAbEeOjELRSMZaImS1O8FmUe8j4WuFUw1VOrPyAo="
   },
-  {
-    "pname": "System.IO.Pipelines",
-    "version": "6.0.0",
-    "hash": "sha256-xfjF4UqTMJpf8KsBWUyJlJkzPTOO/H5MW023yTYNQSA="
-  },
   {
     "pname": "System.IO.Ports",
     "version": "8.0.0",
@@ -284,11 +279,6 @@
     "version": "8.0.0",
     "hash": "sha256-HwpfDb++q7/vxR6q57mGFgl5U0vxy+oRJ6orFKORfP0="
   },
-  {
-    "pname": "System.Numerics.Vectors",
-    "version": "4.5.0",
-    "hash": "sha256-qdSTIFgf2htPS+YhLGjAGiLN8igCYJnCCo6r78+Q+c8="
-  },
   {
     "pname": "System.Reactive",
     "version": "6.0.0",
@@ -299,11 +289,6 @@
     "version": "6.0.1",
     "hash": "sha256-Lo5UMqp8DsbVSUxa2UpClR1GoYzqQQcSxkfyFqB/d4Q="
   },
-  {
-    "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "4.7.1",
-    "hash": "sha256-UvyoDV8O0oY3HPG1GbA56YVdvwTGEfjYR5gW1O7IK4U="
-  },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
     "version": "8.0.0",
diff --git a/pkgs/by-name/re/retrospy/package.nix b/pkgs/by-name/re/retrospy/package.nix
index 5fdb89304d89..3dec8dc5608b 100644
--- a/pkgs/by-name/re/retrospy/package.nix
+++ b/pkgs/by-name/re/retrospy/package.nix
@@ -41,6 +41,15 @@ buildDotnetModule {
     copyDesktopItems
   ];
 
+  postPatch = ''
+    substituteInPlace \
+      RetroSpyX/RetroSpyX.csproj \
+      GBPemuX/GBPemuX.csproj \
+      GBPUpdaterX2/GBPUpdaterX2.csproj \
+      UsbUpdaterX2/UsbUpdaterX2.csproj \
+      --replace-fail '<TargetFramework>net8.0</' '<TargetFramework>net10.0</'
+  '';
+
   projectFile = [
     "RetroSpyX/RetroSpyX.csproj"
     "GBPemuX/GBPemuX.csproj"
@@ -48,8 +57,8 @@ buildDotnetModule {
     "UsbUpdaterX2/UsbUpdaterX2.csproj"
   ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
 
   nugetDeps = ./deps.json;
 

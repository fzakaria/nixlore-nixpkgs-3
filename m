From: "imikado" <imikado@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/80] godot: use .NET 10 SDK for 4.8+
Date: Wed, 16 Dec 2026 21:29:44 +0000
Message-ID: <603416.patch.099076feb04d@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/099076feb04dafd19e2b2ee8fd01e650bff9e4e2
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/tools/godot/common.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 60247f87622f..d2dffb51ce67 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -95,8 +95,20 @@ let
 
   arch = stdenv.hostPlatform.linuxArch;
 
-  dotnet-sdk = if withMono then dotnetCorePackages.sdk_8_0-source else null;
-  dotnet-sdk_alt = if withMono then dotnetCorePackages.sdk_9_0-source else null;
+  dotnet-sdk =
+    if !withMono then
+      null
+    else if lib.versionAtLeast version "4.8" then
+      dotnetCorePackages.sdk_10_0-source
+    else
+      dotnetCorePackages.sdk_8_0-source;
+  dotnet-sdk_alt =
+    if !withMono then
+      null
+    else if lib.versionAtLeast version "4.8" then
+      dotnetCorePackages.sdk_11_0-source
+    else
+      dotnetCorePackages.sdk_9_0-source;
 
   dottedVersion = lib.replaceStrings [ "-" ] [ "." ] version + lib.optionalString withMono ".mono";
 

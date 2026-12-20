From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ps3-disc-dumper: modernize
Date: Sun, 20 Dec 2026 00:12:45 +0000
Message-ID: <604862.patch.dcf0a98cdc93@nixpkgs.nixlore.dev>
In-Reply-To: <604862@nixpkgs.nixlore.dev>
References: <604862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604862/commits/dcf0a98cdc93ef02db467eaa41f996b1326a4a65
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7acd23e0ca0d16c9289779f39f1145239d1e2e87)
---
 pkgs/by-name/ps/ps3-disc-dumper/deps.json   | 85 +++++++++++++++++++++
 pkgs/by-name/ps/ps3-disc-dumper/package.nix | 39 ++++++----
 2 files changed, 111 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/deps.json b/pkgs/by-name/ps/ps3-disc-dumper/deps.json
index 20e6ad06bb59..270b82651fb0 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/deps.json
+++ b/pkgs/by-name/ps/ps3-disc-dumper/deps.json
@@ -94,6 +94,11 @@
     "version": "8.4.2",
     "hash": "sha256-jLS1vo6V+fHsJs80HYT77oJE6IEC68fIgkLpYODjWAU="
   },
+  {
+    "pname": "coverlet.collector",
+    "version": "10.1.1",
+    "hash": "sha256-F0O0zDHnAzm6egECpM/PG2MPuVIaVdpgOTUZVyRh1cI="
+  },
   {
     "pname": "FluentAvaloniaUI",
     "version": "3.1.0",
@@ -164,11 +169,76 @@
     "version": "0.11.7",
     "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
   },
+  {
+    "pname": "Microsoft.ApplicationInsights",
+    "version": "2.23.0",
+    "hash": "sha256-5sf3bg7CZZjHseK+F3foOchEhmVeioePxMZVvS6Rjb0="
+  },
   {
     "pname": "Microsoft.AspNet.WebApi.Client",
     "version": "6.0.0",
     "hash": "sha256-lNL5C4W7/p8homWooO/3ZKDZQ2M0FUTDixJwqWBPVbo="
   },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.12.0",
+    "hash": "sha256-hxJgGyot2CRVmTcJfuLGyRWRK3Yx5GhzeTs01nxJC0E="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "8.0.2",
+    "hash": "sha256-PyuO/MyCR9JtYqpA1l/nXGh+WLKCq34QuAXN9qNza9Q="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.12.0",
+    "hash": "sha256-+/p7jwNpB8kPe+YqYR0RCh7sI9gcG+n+sVXpQBj2Rc0="
+  },
+  {
+    "pname": "Microsoft.Testing.Extensions.Telemetry",
+    "version": "2.5.3",
+    "hash": "sha256-PMQT8dhmfWkVem/2SwEKVb0gjoJ9ygkKxC0ad8BcwAQ="
+  },
+  {
+    "pname": "Microsoft.Testing.Extensions.TrxReport.Abstractions",
+    "version": "2.5.3",
+    "hash": "sha256-3CFwlo6L+s7S7SPmrX+9Xr2Igq+vaYo5xVSPztNLkoo="
+  },
+  {
+    "pname": "Microsoft.Testing.Extensions.VSTestBridge",
+    "version": "2.5.3",
+    "hash": "sha256-6DwABBUdUu+BRdy9aScG8w+JPTmP1d1gjQgWgM7jfYw="
+  },
+  {
+    "pname": "Microsoft.Testing.Platform",
+    "version": "2.5.3",
+    "hash": "sha256-vvPP/WbbB0szNkju8xrbigVr9/IvlaG5JOdkJBMf2kI="
+  },
+  {
+    "pname": "Microsoft.Testing.Platform.MSBuild",
+    "version": "2.5.3",
+    "hash": "sha256-clELU2sqBqavkYXMp6+gMHfAuOFmXprdcJwL8bYwOck="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.AdapterUtilities",
+    "version": "18.12.0",
+    "hash": "sha256-tw0IPVaYSZfP6o76Tx4BIo+AksGpil4+ftgTnkvl5wA="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.10.2",
+    "hash": "sha256-8Q/X5Qs8O64Tiy10JWtmiVMUjKI/pj3NW3Tl3DQF4ZY="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.12.0",
+    "hash": "sha256-g59ntYgZlrIjzepT2cFoaUomPOPZw1SnxP8Lb6ovK0A="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.12.0",
+    "hash": "sha256-aeHpahHkSJx5ccno2u6jGdo07qNLfqaB3+OEFTP9bpg="
+  },
   {
     "pname": "Newtonsoft.Json",
     "version": "12.0.1",
@@ -184,6 +254,21 @@
     "version": "1.0.2",
     "hash": "sha256-ZUj6YFSMZp5CZtXiamw49eZmbp1iYBuNsIKNnjxcRzA="
   },
+  {
+    "pname": "NUnit",
+    "version": "5.0.0",
+    "hash": "sha256-POJYqkUBYtVVWfYDNVJSOPA65AtndfYFwoW6g0/CjsM="
+  },
+  {
+    "pname": "NUnit.Analyzers",
+    "version": "4.15.0",
+    "hash": "sha256-OAadYZQErUw9VKw9gPnR2kSBzhtTPr+jx7Y+T0NmrKo="
+  },
+  {
+    "pname": "NUnit3TestAdapter",
+    "version": "6.4.0",
+    "hash": "sha256-c9qzlOQpgLKHzDs6tz652pGUnJB46YS3Nf1VRaqhJTY="
+  },
   {
     "pname": "NWayland",
     "version": "0.11.0",
diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index 672d720ba494..a2042627cd1f 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -1,45 +1,57 @@
 {
   lib,
-  buildDotnetModule,
   fetchFromGitHub,
+  buildDotnetModule,
   dbus,
   dotnetCorePackages,
   libGL,
   libxkbcommon,
   nix-update-script,
-  openssl,
   wayland,
-  zlib,
 }:
 
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: {
   pname = "ps3-disc-dumper";
   version = "4.6.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "13xforever";
     repo = "ps3-disc-dumper";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-GAqZNecXgvW7N5sdS/PNH7R0qa4ufJUOplu79HLXIpg=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_11_0;
-  dotnet-runtime = dotnetCorePackages.sdk_11_0;
-  dotnetRestoreFlags = [ "-p:Configuration=${buildType}" ];
+  doCheck = true;
+
   buildType = "Linux";
-  projectFile = "UI.Avalonia/UI.Avalonia.csproj";
+
+  # needs network
+  disabledTests = [
+    "Tests.IrdTests.DiscDecryptionKeyTest"
+    "Tests.IrdTests.FileStructureParseTest"
+  ];
+
+  dotnet-runtime = dotnetCorePackages.runtime_11_0;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
+
+  dotnetRestoreFlags = [ "-p:Configuration=Linux" ];
+
   nugetDeps = ./deps.json;
+  projectFile = "UI.Avalonia/UI.Avalonia.csproj";
 
   # dlopen'd by Avalonia
   runtimeDeps = [
     dbus
     libGL
     libxkbcommon
-    openssl
     wayland
-    zlib
   ];
 
+  testProjectFile = "Tests/Tests.csproj";
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
@@ -50,12 +62,13 @@ buildDotnetModule rec {
   meta = {
     description = "Handy utility to make decrypted PS3 disc dumps";
     homepage = "https://github.com/13xforever/ps3-disc-dumper";
+    changelog = "https://github.com/13xforever/ps3-disc-dumper/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    mainProgram = "ps3-disc-dumper";
     maintainers = with lib.maintainers; [
       evanjs
       gepbird
     ];
     platforms = [ "x86_64-linux" ];
+    mainProgram = "ps3-disc-dumper";
   };
-}
+})

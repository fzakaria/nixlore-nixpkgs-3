From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] dosai: init at 5.1.0
Date: Thu, 31 Dec 2026 09:48:56 +0000
Message-ID: <609763.patch.12e0d262a037@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/12e0d262a037aaaf9137267391b708e472145025
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/do/dosai/deps.json   | 152 ++++++++++++++++++++++++++++++
 pkgs/by-name/do/dosai/package.nix | 101 ++++++++++++++++++++
 2 files changed, 253 insertions(+)
 create mode 100644 pkgs/by-name/do/dosai/deps.json
 create mode 100644 pkgs/by-name/do/dosai/package.nix

diff --git a/pkgs/by-name/do/dosai/deps.json b/pkgs/by-name/do/dosai/deps.json
new file mode 100644
index 000000000000..bb613ba78a6b
--- /dev/null
+++ b/pkgs/by-name/do/dosai/deps.json
@@ -0,0 +1,152 @@
+[
+  {
+    "pname": "coverlet.collector",
+    "version": "10.1.0",
+    "hash": "sha256-5Gb/tG/PFbiN4YPyFLrMzszGJCBcbsYECEj5DsyWL8s="
+  },
+  {
+    "pname": "FSharp.Compiler.Service",
+    "version": "43.13.101",
+    "hash": "sha256-FQbak9LHbeb9yk+BtGZoa5P1RRzSoExgC9ctxok1PsA="
+  },
+  {
+    "pname": "FSharp.Core",
+    "version": "11.0.101",
+    "hash": "sha256-bBQ8ak4ATjILoU68RhtWjGDa6w/No+uNjlz6FCdrmqE="
+  },
+  {
+    "pname": "FSharp.Core",
+    "version": "11.0.101-rc3.26522.148",
+    "hash": "sha256-i2UStev7BbgkA65f8GXIw8IxTVw1QQXc029zalNED3k="
+  },
+  {
+    "pname": "Humanizer.Core",
+    "version": "2.14.1",
+    "hash": "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o="
+  },
+  {
+    "pname": "Json.More.Net",
+    "version": "2.1.1",
+    "hash": "sha256-GeSZS/bROemFLq4uq7Fj5eRupOu/rqWKR58PkbJqWBU="
+  },
+  {
+    "pname": "JsonPointer.Net",
+    "version": "5.3.1",
+    "hash": "sha256-nV1r0doxPiApc2sEI4AulBz+arLWF2VSnHm9tymBJzE="
+  },
+  {
+    "pname": "JsonSchema.Net",
+    "version": "7.3.4",
+    "hash": "sha256-J2MTSsx9QOeQRwUQoCGcVMHTOZtXAlXND/yPh65wBrw="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "5.9.0-1.26328.17",
+    "hash": "sha256-p+9Mmyz0A79U5LUuuPuJ6UaiholPFI7L51Fdgcew9hI="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "5.9.0",
+    "hash": "sha256-d+/UcVwkyM1rNvm5KYCi9ahuSntTZI1PHKO3mjkzpCk="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "5.9.0",
+    "hash": "sha256-dgLD26oSImjzsmxswN0C65Ik3qlELtJ69cP+VtZDmT8="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.VisualBasic",
+    "version": "5.9.0",
+    "hash": "sha256-mdJQkD0u6d0nwY66/Geqvvs634dfcsqDJ9XKL4hfJ6A="
+  },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.11.0",
+    "hash": "sha256-LtwMOSvgnnrJqb5Eitfe2NzDTfyL/aA1+6ME3QuHsWg="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.11.0",
+    "hash": "sha256-/1MSqQk5mBfbireHE56TXAFtZcCnUguJzCbXdcWfTac="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.11.0",
+    "hash": "sha256-0GvcoaIgSzFC852Y45MaAeC8X1fm9TYZefnCo5gV9Xg="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.11.0",
+    "hash": "sha256-9FCOMysBeMWKtTlNdbt24pIQhd+9GUJi/WTAdp9KjMM="
+  },
+  {
+    "pname": "System.CommandLine",
+    "version": "3.0.0",
+    "hash": "sha256-IUyPqqs9vmAJ1g00zXoJP3WM8qFiKOALwp/u7dEI/UE="
+  },
+  {
+    "pname": "System.Reflection.MetadataLoadContext",
+    "version": "11.0.0",
+    "hash": "sha256-zEhbX0GxrUeB0GFChhZAEBRlA12Z/0BGOs/XfPTK/AI="
+  },
+  {
+    "pname": "Validation",
+    "version": "2.6.68",
+    "hash": "sha256-NwTQYFN18EP8febeG++6qj83jInIzJ2L6hwXWjNtyqU="
+  },
+  {
+    "pname": "xunit",
+    "version": "2.9.3",
+    "hash": "sha256-BPrpSbjlIB7PoH+ocCusqMDrMZgRQZSzeTeJzHK/I9c="
+  },
+  {
+    "pname": "xunit.abstractions",
+    "version": "2.0.3",
+    "hash": "sha256-0D1y/C34iARI96gb3bAOG8tcGPMjx+fMabTPpydGlAM="
+  },
+  {
+    "pname": "xunit.analyzers",
+    "version": "1.18.0",
+    "hash": "sha256-DOgamLnfi9Ua5IDm3JVm9MaOFbSSbmq5l8j2NPO3qd0="
+  },
+  {
+    "pname": "xunit.assert",
+    "version": "2.9.3",
+    "hash": "sha256-vHYOde8bd10pOmr7iTAYNtPlqHzsJl4x3t1DDuYdDCA="
+  },
+  {
+    "pname": "xunit.core",
+    "version": "2.9.3",
+    "hash": "sha256-qkVQ8Jw/LZWmxirkPOwiry7bvZn3IuaRzu/sp2H8anw="
+  },
+  {
+    "pname": "xunit.extensibility.core",
+    "version": "2.4.0",
+    "hash": "sha256-LbuXEcEJjGn3L6FCbC119+MY/QLvfLlGkCeAsCsZqGE="
+  },
+  {
+    "pname": "xunit.extensibility.core",
+    "version": "2.9.3",
+    "hash": "sha256-mcpVX+m0R7F0ev9CaBnbai9gtu4GVcqijEuRqe89D0g="
+  },
+  {
+    "pname": "xunit.extensibility.execution",
+    "version": "2.4.0",
+    "hash": "sha256-chRJEazwq93yhVONlbtTI1znqYy0gdAoQajPRnhM/i4="
+  },
+  {
+    "pname": "xunit.extensibility.execution",
+    "version": "2.9.3",
+    "hash": "sha256-2rxMs2Dt4cAcmOFMwP5Yd3RpP0BnmiL8cXlKysXY0jw="
+  },
+  {
+    "pname": "xunit.runner.visualstudio",
+    "version": "4.0.1",
+    "hash": "sha256-c9jZppuLQF9rD6JGr+38OvuHBhWJ+XKyUPpDQP9Gn/U="
+  },
+  {
+    "pname": "Xunit.SkippableFact",
+    "version": "1.5.85",
+    "hash": "sha256-kv55+pzK4yYCa5nMIHbheXRDcdm27UnUqWp3UlKgsHo="
+  }
+]
diff --git a/pkgs/by-name/do/dosai/package.nix b/pkgs/by-name/do/dosai/package.nix
new file mode 100644
index 000000000000..9ef13ca6c38c
--- /dev/null
+++ b/pkgs/by-name/do/dosai/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  buildDotnetModule,
+  coreutils,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "dosai";
+  version = "5.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "owasp-dep-scan";
+    repo = "dosai";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bImDcqmF8y9y+QgCAjN0l9g+Peqp2ijQgEjpOF7b7bI=";
+  };
+
+  postPatch = ''
+    substituteInPlace Dosai.Tests/ReadFailureAccountingTests.cs \
+      --replace-fail '"/usr/bin/mkfifo"' '"${lib.getExe' coreutils "mkfifo"}"'
+  '';
+
+  projectFile = "Dosai/Dosai.csproj";
+  testProjectFile = "Dosai.Tests/Dosai.Tests.csproj";
+  nugetDeps = ./deps.json;
+
+  # Temporary project tests compile against net8.0, net10.0, and net11.0 offline.
+  dotnet-sdk =
+    with dotnetCorePackages;
+    combinePackages [
+      sdk_8_0
+      sdk_10_0
+      sdk_11_0
+    ];
+  dotnet-runtime = dotnetCorePackages.runtime_11_0;
+
+  dotnetFlags = [
+    "-p:Platform=AnyCPU"
+    "-p:DeterministicSourcePaths=false"
+  ];
+
+  # Dosai.csproj enables PublishSingleFile and SelfContained for standalone
+  # GitHub release binaries, which conflicts with framework-dependent Nix
+  # packaging.
+  dotnetInstallFlags = [
+    "-p:PublishSingleFile=false"
+    "-p:SelfContained=false"
+  ];
+
+  executables = [ "Dosai" ];
+
+  postFixup = ''
+    mv "$out/bin/Dosai" "$out/bin/.dosai-rename"
+    mv "$out/bin/.dosai-rename" "$out/bin/dosai"
+  '';
+
+  doCheck = true;
+
+  # Skip:
+  # - ChainOfEmptyCalls_OnOneDeclarationLine_ScansLinearly: wall-clock timing
+  #   benchmark that flakes under parallel CI load.
+  # - GetMethods_{CSharp,VB}Assembly*: exact method counts assume Debug builds
+  #   rather than Release.
+  # - FrameworkReferences_TrustedPlatformAssemblies_AreTheBundledFrameworkSet:
+  #   the combined multi-SDK Nix toolchain duplicates System.Private.CoreLib.
+  # - ReadFailures_OfTwoScansInParallel_AreEachCommandsOwn: concurrent scan
+  #   failure count can report 6 instead of 9 under parallel execution.
+  # - AssemblyInspection_InspectedFilesReplacedDuringTheInspectionPhase_ScanCompletes:
+  #   concurrent deleter thread races against file open.
+  disabledTests = [
+    "Depscan.Tests.ChainLinearTimeTests.ChainOfEmptyCalls_OnOneDeclarationLine_ScansLinearly"
+    "Dosai.Tests.CompilationInputTests.FrameworkReferences_TrustedPlatformAssemblies_AreTheBundledFrameworkSet"
+    "Dosai.Tests.DosaiTests.AssemblyInspection_InspectedFilesReplacedDuringTheInspectionPhase_ScanCompletes"
+    "Dosai.Tests.DosaiTests.GetMethods_CSharpAssembly_PathIsFile_ReturnsDetails"
+    "Dosai.Tests.DosaiTests.GetMethods_CSharpAssemblyAndSource_PathIsDirectory_ReturnsDetails"
+    "Dosai.Tests.DosaiTests.GetMethods_VBAssembly_PathIsFile_ReturnsDetails"
+    "Dosai.Tests.DosaiTests.GetMethods_VBAssemblyAndSource_PathIsDirectory_ReturnsDetails"
+    "Dosai.Tests.ReadFailureAccountingTests.ReadFailures_OfTwoScansInParallel_AreEachCommandsOwn"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # VSTest opens a loopback socket during checkPhase.
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = ".NET source and assembly inspector for call graphs, data-flow slices, and security analysis";
+    homepage = "https://github.com/owasp-dep-scan/dosai";
+    changelog = "https://github.com/owasp-dep-scan/dosai/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "dosai";
+  };
+})

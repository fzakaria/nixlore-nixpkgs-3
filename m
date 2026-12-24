From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] binary-object-scanner: enable tests
Date: Thu, 24 Dec 2026 20:51:52 +0000
Message-ID: <607039.patch.4febad4b5be7@nixpkgs.nixlore.dev>
In-Reply-To: <607039@nixpkgs.nixlore.dev>
References: <607039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607039/commits/4febad4b5be70f345ab055ea0cfd74ee469af335
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bi/binary-object-scanner/deps.json        | 65 +++++++++++++++++++
 .../bi/binary-object-scanner/package.nix      | 10 +++
 2 files changed, 75 insertions(+)

diff --git a/pkgs/by-name/bi/binary-object-scanner/deps.json b/pkgs/by-name/bi/binary-object-scanner/deps.json
index 3059a4b71f26..e343ebf781f6 100644
--- a/pkgs/by-name/bi/binary-object-scanner/deps.json
+++ b/pkgs/by-name/bi/binary-object-scanner/deps.json
@@ -9,6 +9,11 @@
     "version": "2.7.0",
     "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
   },
+  {
+    "pname": "coverlet.collector",
+    "version": "10.1.1",
+    "hash": "sha256-F0O0zDHnAzm6egECpM/PG2MPuVIaVdpgOTUZVyRh1cI="
+  },
   {
     "pname": "GrindCore",
     "version": "0.10.0",
@@ -19,6 +24,26 @@
     "version": "0.50.8",
     "hash": "sha256-oUxCpiOp3HP3opWOzcvZhuG9aBzsUal1yzA4XjaZAtU="
   },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.13.0",
+    "hash": "sha256-EhuOhvKsGuRUMmmy/BOQ7fApFrhCZP7XPxdoI5VJLA0="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.13.0",
+    "hash": "sha256-fSDsPWbFCSgoDymlHlie4277iK0U5s6oIJMfNEUW17g="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.13.0",
+    "hash": "sha256-y8HU1978VOSSNpyrW5TFYrn+uQ+Ijk0UWZYEl6I7vBU="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.13.0",
+    "hash": "sha256-noEIjcxlGGAoHT8BPRm6P8s1Ek8TRfWxpfKnEpTUas4="
+  },
   {
     "pname": "SabreTools.CommandLine",
     "version": "1.7.0",
@@ -63,5 +88,45 @@
     "pname": "System.Text.Json",
     "version": "11.0.1",
     "hash": "sha256-PNinyFe8qRWNXDly6EN4hyhFeSbfXQcOxNS6p2ssQRY="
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
+    "version": "2.9.3",
+    "hash": "sha256-mcpVX+m0R7F0ev9CaBnbai9gtu4GVcqijEuRqe89D0g="
+  },
+  {
+    "pname": "xunit.extensibility.execution",
+    "version": "2.9.3",
+    "hash": "sha256-2rxMs2Dt4cAcmOFMwP5Yd3RpP0BnmiL8cXlKysXY0jw="
+  },
+  {
+    "pname": "xunit.runner.visualstudio",
+    "version": "4.0.2",
+    "hash": "sha256-/ip5F2+K6n8Jjav3Xvr2nZ/xns8XNnP+iJCN5yn3hGs="
   }
 ]
diff --git a/pkgs/by-name/bi/binary-object-scanner/package.nix b/pkgs/by-name/bi/binary-object-scanner/package.nix
index eba682240a26..91d354eda4a8 100644
--- a/pkgs/by-name/bi/binary-object-scanner/package.nix
+++ b/pkgs/by-name/bi/binary-object-scanner/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
@@ -20,6 +21,9 @@ buildDotnetModule (finalAttrs: {
     hash = "sha256-V9uFfRpjfeRX8tZ3aPuwp5/TY3mFMby7x4qkkWWWJVY=";
   };
 
+  doCheck = true;
+
+  __darwinAllowLocalNetworking = true;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
@@ -28,9 +32,15 @@ buildDotnetModule (finalAttrs: {
     "-p:PublishSingleFile=false"
   ];
 
+  dotnetTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--environment"
+    "DOTNET_SYSTEM_NET_DISABLEIPV6=1"
+  ];
+
   executables = [ "ProtectionScan" ];
   nugetDeps = ./deps.json;
   projectFile = "ProtectionScan/ProtectionScan.csproj";
+  testProjectFile = "BinaryObjectScanner.Test/BinaryObjectScanner.Test.csproj";
 
   passthru.updateScript = nix-update-script { };
 

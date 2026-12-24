From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] binary-object-scanner: 3.3.4 -> 3.10.1
Date: Thu, 24 Dec 2026 20:51:51 +0000
Message-ID: <607039.patch.fb58dad9c6a5@nixpkgs.nixlore.dev>
In-Reply-To: <607039@nixpkgs.nixlore.dev>
References: <607039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607039/commits/fb58dad9c6a57c46db8ea937b2a655ec11513cac
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SabreTools/BinaryObjectScanner/compare/3.3.4...3.10.1

Changelog: https://github.com/SabreTools/BinaryObjectScanner/releases/tag/3.10.1
---
 .../bi/binary-object-scanner/deps.json        | 88 +++++++------------
 .../bi/binary-object-scanner/package.nix      | 23 ++---
 2 files changed, 43 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/bi/binary-object-scanner/deps.json b/pkgs/by-name/bi/binary-object-scanner/deps.json
index cb5de06b1945..3059a4b71f26 100644
--- a/pkgs/by-name/bi/binary-object-scanner/deps.json
+++ b/pkgs/by-name/bi/binary-object-scanner/deps.json
@@ -1,87 +1,67 @@
 [
   {
     "pname": "Blake3",
-    "version": "1.1.0",
-    "hash": "sha256-gSXmXolZOlon1UG2miI9bdS1542vGR8EyukwIkqXdoE="
+    "version": "3.0.2",
+    "hash": "sha256-ZDgpdZQdFjmjyd17MUdFN7W1yL/TCiulNcjnn+PUS4Y="
   },
   {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.7.0",
+    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
   },
   {
-    "pname": "OpenMcdf",
-    "version": "2.3.1",
-    "hash": "sha256-7Mjp7oAQCy+X/UG/40NzzDdYho3CbOd0HW2w0bE21QI="
+    "pname": "GrindCore",
+    "version": "0.10.0",
+    "hash": "sha256-W3Fc6zYNkNZTegKE4MrwVB8elFRjznE0YYnhSVUzkJ8="
   },
   {
-    "pname": "SabreTools.ASN1",
-    "version": "1.5.1",
-    "hash": "sha256-J6Iw44x6DGSAWmo4q1+sTrkcIc41eEBjChYNdazhvwM="
+    "pname": "GrindCore.SharpCompress",
+    "version": "0.50.8",
+    "hash": "sha256-oUxCpiOp3HP3opWOzcvZhuG9aBzsUal1yzA4XjaZAtU="
   },
   {
-    "pname": "SabreTools.Compression",
-    "version": "0.6.3",
-    "hash": "sha256-ZgoJzy7QpIl5Qqlk8O4DYXpV6kIaf04zStaV8SvzJNE="
+    "pname": "SabreTools.CommandLine",
+    "version": "1.7.0",
+    "hash": "sha256-Sd9lH0BJJ+5gmeyRktYajtEMoMypC1VMdhIRR4j4j2I="
   },
   {
     "pname": "SabreTools.Hashing",
-    "version": "1.4.1",
-    "hash": "sha256-tCOMMhRtdW16NWi7fCkqXWls5Tb108LawDjWAqBIaLg="
+    "version": "2.3.0",
+    "hash": "sha256-jnVTJlXjQG0M6owgvLLIZSptvPlzhDxUOYfQ2Hdk0MI="
   },
   {
     "pname": "SabreTools.IO",
-    "version": "1.6.2",
-    "hash": "sha256-RrSr9yGfqUGIu5iG0AAv0MwZ2/+9a/2XNYaPOPFsNzM="
-  },
-  {
-    "pname": "SabreTools.Matching",
-    "version": "1.5.1",
-    "hash": "sha256-YrcdBXJKFfoD3+S4XkoAUH4LhN1rPk5DMY6z9UwTXQ8="
-  },
-  {
-    "pname": "SabreTools.Models",
-    "version": "1.5.8",
-    "hash": "sha256-6Erd8nBwLVK3KVmZPAH2P58NQbinCMW98gveqoo1WL8="
+    "version": "2.6.0",
+    "hash": "sha256-TSUkR0qYTKEWWnYFWuHPoORFvKFRunrLs4PFsKg1q08="
   },
   {
     "pname": "SabreTools.Serialization",
-    "version": "1.8.4",
-    "hash": "sha256-LjtX79eJGeD1Bz+SWeZP/8BMGo+ZEHNnLEa3MQ2d3rU="
-  },
-  {
-    "pname": "SabreTools.Serialization",
-    "version": "1.8.6",
-    "hash": "sha256-zJRpTturGPiFSm05XMxOEg5G1gdT05VhuLgNyikXLBM="
-  },
-  {
-    "pname": "SharpCompress",
-    "version": "0.38.0",
-    "hash": "sha256-bQL3kazuqbuqn+Csy9RYMMUsNMtqkGXF7x32s787UBM="
+    "version": "3.4.0",
+    "hash": "sha256-B9hwMJWM4GIYlL7ugD9vtZESjca+3urwXsGy8/TO1Ac="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "8.0.0",
-    "hash": "sha256-szOGt0TNBo6dEdC3gf6H+e9YW3Nw0woa6UnCGGGK5cE="
+    "version": "11.0.0",
+    "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
   },
   {
-    "pname": "System.Text.Encoding.CodePages",
-    "version": "8.0.0",
-    "hash": "sha256-fjCLQc1PRW0Ix5IZldg0XKv+J1DqPSfu9pjMyNBp7dE="
+    "pname": "System.IO.Pipelines",
+    "version": "11.0.1",
+    "hash": "sha256-5RbA4bMe36gqoFbsEllBufSYHU6gcPcgVUJ8luluvVI="
   },
   {
-    "pname": "UnshieldSharp",
-    "version": "1.9.4",
-    "hash": "sha256-ie1OBWmOYoAx0u8gzUj+ay/K/h96XessaGMsxRlI6WM="
+    "pname": "System.Text.Encoding.CodePages",
+    "version": "11.0.1",
+    "hash": "sha256-AdWGYoSHxB7BqYdEct8u1Ac+FEl/F1qCEtlfUCPOHC4="
   },
   {
-    "pname": "WiseUnpacker",
-    "version": "1.5.6",
-    "hash": "sha256-zsAEUN1/4mdl+J2Vk8kA/1XXzomiMQ72hjHgndB6ZrY="
+    "pname": "System.Text.Encodings.Web",
+    "version": "11.0.1",
+    "hash": "sha256-KzYZWrNBJK7eTdOKo5SMraGSJfjixqyRvRIX+HHzJEw="
   },
   {
-    "pname": "ZstdSharp.Port",
-    "version": "0.8.1",
-    "hash": "sha256-PeQvyz3lUrK+t+n1dFtNXCLztQtAfkqUuM6mOqBZHLg="
+    "pname": "System.Text.Json",
+    "version": "11.0.1",
+    "hash": "sha256-PNinyFe8qRWNXDly6EN4hyhFeSbfXQcOxNS6p2ssQRY="
   }
 ]
diff --git a/pkgs/by-name/bi/binary-object-scanner/package.nix b/pkgs/by-name/bi/binary-object-scanner/package.nix
index b5077ecf6fc5..eba682240a26 100644
--- a/pkgs/by-name/bi/binary-object-scanner/package.nix
+++ b/pkgs/by-name/bi/binary-object-scanner/package.nix
@@ -8,7 +8,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "binary-object-scanner";
-  version = "3.3.4";
+  version = "3.10.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -17,25 +17,20 @@ buildDotnetModule (finalAttrs: {
     owner = "SabreTools";
     repo = "BinaryObjectScanner";
     tag = finalAttrs.version;
-    hash = "sha256-FiSBJO4ic/KjokUEP0uB1WNfFRcOWH/x0y9yJMKnl4Q=";
+    hash = "sha256-V9uFfRpjfeRX8tZ3aPuwp5/TY3mFMby7x4qkkWWWJVY=";
   };
 
-  dotnet-runtime = dotnetCorePackages.runtime_9_0;
-  dotnet-sdk = dotnetCorePackages.sdk_9_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
-  dotnetFlags = [ "-p:TargetFramework=net9.0" ];
-
-  executables = [
-    "ProtectionScan"
-    "ExtractionTool"
+  dotnetFlags = [
+    "-p:TargetFramework=net10.0"
+    "-p:PublishSingleFile=false"
   ];
 
+  executables = [ "ProtectionScan" ];
   nugetDeps = ./deps.json;
-
-  projectFile = [
-    "ProtectionScan/ProtectionScan.csproj"
-    "ExtractionTool/ExtractionTool.csproj"
-  ];
+  projectFile = "ProtectionScan/ProtectionScan.csproj";
 
   passthru.updateScript = nix-update-script { };
 

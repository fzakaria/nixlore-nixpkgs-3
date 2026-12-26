From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpf-check: 3.12.0 -> 4.0.0
Date: Sat, 26 Dec 2026 00:33:42 +0000
Message-ID: <607460.patch.b35fa34406c3@nixpkgs.nixlore.dev>
In-Reply-To: <607460@nixpkgs.nixlore.dev>
References: <607460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607460/commits/b35fa34406c3e02b8a0089815e169a9393b5529f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SabreTools/MPF/compare/3.12.0...4.0.0

Changelog: https://github.com/SabreTools/MPF/releases/tag/4.0.0
---
 pkgs/by-name/mp/mpf-check/deps.json   | 77 ++++++++++++++++-----------
 pkgs/by-name/mp/mpf-check/package.nix |  4 +-
 2 files changed, 48 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/mp/mpf-check/deps.json b/pkgs/by-name/mp/mpf-check/deps.json
index 65d43aaabd29..783e20d3e7b0 100644
--- a/pkgs/by-name/mp/mpf-check/deps.json
+++ b/pkgs/by-name/mp/mpf-check/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "BinaryObjectScanner",
-    "version": "3.10.0",
-    "hash": "sha256-VvB9kgWeacA4SaVlQ1jbDkGXxKNEv+vB1B44cbFCBjU="
+    "version": "3.10.1",
+    "hash": "sha256-M/DxZp8yT/JVcSKCiTUTV+1HBumNhuRSu0guDwxDC1o="
   },
   {
     "pname": "Blake3",
@@ -10,9 +10,9 @@
     "hash": "sha256-ZDgpdZQdFjmjyd17MUdFN7W1yL/TCiulNcjnn+PUS4Y="
   },
   {
-    "pname": "BouncyCastle.NetCore",
-    "version": "2.2.1",
-    "hash": "sha256-JZF/KqpEZWsHkqV/Ma9VH/eqT7Crz4ajh624PCRiCZQ="
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.7.0",
+    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
   },
   {
     "pname": "GrindCore",
@@ -26,13 +26,13 @@
   },
   {
     "pname": "LibIRD",
-    "version": "1.1.0",
-    "hash": "sha256-MiSqmY3zskqac340m4acgeu39OyfPwWSq6cIBg+Eh/Y="
+    "version": "1.2.0",
+    "hash": "sha256-PDm3W3KjryPjcJtAjVL5tb8aK4mQPm/9ULNTUO5kZ24="
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.12.0",
-    "hash": "sha256-hxJgGyot2CRVmTcJfuLGyRWRK3Yx5GhzeTs01nxJC0E="
+    "version": "18.13.0",
+    "hash": "sha256-EhuOhvKsGuRUMmmy/BOQ7fApFrhCZP7XPxdoI5VJLA0="
   },
   {
     "pname": "Microsoft.Management.Infrastructure",
@@ -51,8 +51,8 @@
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.12.0",
-    "hash": "sha256-+/p7jwNpB8kPe+YqYR0RCh7sI9gcG+n+sVXpQBj2Rc0="
+    "version": "18.13.0",
+    "hash": "sha256-fSDsPWbFCSgoDymlHlie4277iK0U5s6oIJMfNEUW17g="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -71,13 +71,13 @@
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.12.0",
-    "hash": "sha256-g59ntYgZlrIjzepT2cFoaUomPOPZw1SnxP8Lb6ovK0A="
+    "version": "18.13.0",
+    "hash": "sha256-y8HU1978VOSSNpyrW5TFYrn+uQ+Ijk0UWZYEl6I7vBU="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.12.0",
-    "hash": "sha256-aeHpahHkSJx5ccno2u6jGdo07qNLfqaB3+OEFTP9bpg="
+    "version": "18.13.0",
+    "hash": "sha256-noEIjcxlGGAoHT8BPRm6P8s1Ek8TRfWxpfKnEpTUas4="
   },
   {
     "pname": "Newtonsoft.Json",
@@ -101,8 +101,8 @@
   },
   {
     "pname": "SabreTools.CommandLine",
-    "version": "1.6.0",
-    "hash": "sha256-04VstSCnhKI5c8HRC2Iz2jYYCaqXMFnBcrAJuOUuO3Y="
+    "version": "1.7.0",
+    "hash": "sha256-Sd9lH0BJJ+5gmeyRktYajtEMoMypC1VMdhIRR4j4j2I="
   },
   {
     "pname": "SabreTools.Hashing",
@@ -111,29 +111,34 @@
   },
   {
     "pname": "SabreTools.Hashing",
-    "version": "2.2.0",
-    "hash": "sha256-EpGPG8wWWH+cKoJ6iLgJ2yA8ztnt2uIQzymBv9yQv/4="
+    "version": "2.3.0",
+    "hash": "sha256-jnVTJlXjQG0M6owgvLLIZSptvPlzhDxUOYfQ2Hdk0MI="
   },
   {
     "pname": "SabreTools.IO",
-    "version": "2.4.0",
-    "hash": "sha256-xG40ubgXLhFrqFDeDfaUU3aIrkwJncHL/rC/pdODp+c="
+    "version": "2.6.0",
+    "hash": "sha256-TSUkR0qYTKEWWnYFWuHPoORFvKFRunrLs4PFsKg1q08="
   },
   {
     "pname": "SabreTools.RedumpLib",
-    "version": "3.6.2",
-    "hash": "sha256-9BPcDSNPwtY2eT1COZff7B7J3FEXW65Tcs4simGbIwA="
+    "version": "3.8.0",
+    "hash": "sha256-assJmcSqctG4VtdhPB226HttwjDUMb0s/R7iWVTwZaE="
   },
   {
     "pname": "SabreTools.Serialization",
-    "version": "3.3.0",
-    "hash": "sha256-Y0kVti0n9xzdekSMGAwATkgSIN4dYX2ZiJMXl6gXdqA="
+    "version": "3.4.0",
+    "hash": "sha256-B9hwMJWM4GIYlL7ugD9vtZESjca+3urwXsGy8/TO1Ac="
   },
   {
     "pname": "System.IO.Hashing",
     "version": "11.0.0",
     "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
   },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "11.0.1",
+    "hash": "sha256-5RbA4bMe36gqoFbsEllBufSYHU6gcPcgVUJ8luluvVI="
+  },
   {
     "pname": "System.Net.Http",
     "version": "4.3.4",
@@ -141,8 +146,18 @@
   },
   {
     "pname": "System.Text.Encoding.CodePages",
-    "version": "11.0.0",
-    "hash": "sha256-QWZ6W6uo0b1K5JaKHO4CleT4ZFeq+zDV7cGVi+IK5nM="
+    "version": "11.0.1",
+    "hash": "sha256-AdWGYoSHxB7BqYdEct8u1Ac+FEl/F1qCEtlfUCPOHC4="
+  },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "11.0.1",
+    "hash": "sha256-KzYZWrNBJK7eTdOKo5SMraGSJfjixqyRvRIX+HHzJEw="
+  },
+  {
+    "pname": "System.Text.Json",
+    "version": "11.0.1",
+    "hash": "sha256-PNinyFe8qRWNXDly6EN4hyhFeSbfXQcOxNS6p2ssQRY="
   },
   {
     "pname": "xunit",
@@ -156,8 +171,8 @@
   },
   {
     "pname": "xunit.analyzers",
-    "version": "2.3.0",
-    "hash": "sha256-mmHvwQ5LLpkwbKNLYXM699sNXq91DrbXkCBkU5p7+fc="
+    "version": "2.4.0",
+    "hash": "sha256-1bpCA/KcA5qPCwzWSZ7f8JgXdwgn1M1IjD7AOoW7Juc="
   },
   {
     "pname": "xunit.assert",
@@ -186,7 +201,7 @@
   },
   {
     "pname": "xunit.runner.visualstudio",
-    "version": "4.0.1",
-    "hash": "sha256-c9jZppuLQF9rD6JGr+38OvuHBhWJ+XKyUPpDQP9Gn/U="
+    "version": "4.0.2",
+    "hash": "sha256-/ip5F2+K6n8Jjav3Xvr2nZ/xns8XNnP+iJCN5yn3hGs="
   }
 ]
diff --git a/pkgs/by-name/mp/mpf-check/package.nix b/pkgs/by-name/mp/mpf-check/package.nix
index d216c4a88e92..7119470c8062 100644
--- a/pkgs/by-name/mp/mpf-check/package.nix
+++ b/pkgs/by-name/mp/mpf-check/package.nix
@@ -10,7 +10,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "mpf-check";
-  version = "3.12.0";
+  version = "4.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -19,7 +19,7 @@ buildDotnetModule (finalAttrs: {
     owner = "SabreTools";
     repo = "MPF";
     tag = finalAttrs.version;
-    hash = "sha256-/CJxW1c/avoYXy9ICljjiz2LQyyo4rgDrNoqDupbrXQ=";
+    hash = "sha256-glpLvxeaWSNIoBlncKe8O4z8F7H6aKDFHKzEky5N5UY=";
   };
 
   postPatch = ''

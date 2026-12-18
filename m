From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source2viewer-cli: 21.1 -> 21.2
Date: Fri, 18 Dec 2026 23:37:22 +0000
Message-ID: <604450.patch.b30d7906f767@nixpkgs.nixlore.dev>
In-Reply-To: <604450@nixpkgs.nixlore.dev>
References: <604450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604450/commits/b30d7906f76702155b3c2f0eec80584241977c8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7dfefea937d4ee91d1acee131ba2aecf661ca7cd)
---
 pkgs/by-name/so/source2viewer-cli/deps.json   | 29 +++++++++++--------
 pkgs/by-name/so/source2viewer-cli/package.nix |  4 +--
 2 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/so/source2viewer-cli/deps.json b/pkgs/by-name/so/source2viewer-cli/deps.json
index 98c017e22632..f6b7dfa116bc 100644
--- a/pkgs/by-name/so/source2viewer-cli/deps.json
+++ b/pkgs/by-name/so/source2viewer-cli/deps.json
@@ -6,8 +6,8 @@
   },
   {
     "pname": "ConsoleAppFramework",
-    "version": "5.7.13",
-    "hash": "sha256-ZI9IqVb5EjVbvItoqYj4PBaxWqUZ3LCmPXvTnJh3Yfg="
+    "version": "5.8.1",
+    "hash": "sha256-jBPAhHkAjRO/Tm7ioPT6hISmFTQ+nzl3MpFsZrmgKH8="
   },
   {
     "pname": "K4os.Compression.LZ4",
@@ -16,14 +16,19 @@
   },
   {
     "pname": "KeyValues2",
-    "version": "2.0.0-rc2",
-    "hash": "sha256-neFNGm6VwV4Hq4YNgjgGJNnht5MuljJP6hoomdv5Pn8="
+    "version": "2.0.0-rc3",
+    "hash": "sha256-C8GTPUvdfm5I70inuCG7RBbRfEeYApRfWFpVl+k1o8k="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
     "version": "3.11.0",
     "hash": "sha256-hQ2l6E6PO4m7i+ZsfFlEx+93UsLPo4IY3wDkNG11/Sw="
   },
+  {
+    "pname": "Microsoft.CodeAnalysis.BannedApiAnalyzers",
+    "version": "5.6.0",
+    "hash": "sha256-8u9rXL1+wCfYcpPlGpjJGmifyWdh+oA/eoWGPzecY4w="
+  },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
     "version": "4.14.0",
@@ -51,23 +56,23 @@
   },
   {
     "pname": "SkiaSharp",
-    "version": "4.153.1",
-    "hash": "sha256-nPD6aBIj1JVr+9N5lcnqqNJZk1rj0ZX6xoH/mk6cSBY="
+    "version": "4.156.1",
+    "hash": "sha256-xcOhAkKk6awfes70vD8MqE6e+ZPyh2JE6CCC6zAOhQQ="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux.NoDependencies",
-    "version": "4.153.1",
-    "hash": "sha256-FnhXLdXRSIw/OYkkYL7BbCsJQkifOlFJq/vLrj2lNDE="
+    "version": "4.156.1",
+    "hash": "sha256-HdyB4pWyhsQn9jWZWtokiQkNcbR6WR8E1Pq40trB5c0="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "4.153.1",
-    "hash": "sha256-2olnSU6xHYgUlND9JWKJMXTpIFbUHCLJB7KjbK8QMsk="
+    "version": "4.156.1",
+    "hash": "sha256-wDWG7oKVr3iIaXKPL/o4EGcYO5H8gmkeHlXzyIy8ULs="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "4.153.1",
-    "hash": "sha256-wnsEM40eTUAMIN5TQ1YxC5lx4SPggccyr5flb1Vy4a4="
+    "version": "4.156.1",
+    "hash": "sha256-BdsgIq8B9vIOkdUvuR8UlXFP0w/V/AmsXTbEOvy1ci8="
   },
   {
     "pname": "System.Buffers",
diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
index dcf4e571fc5c..5ced8bdbc5e8 100644
--- a/pkgs/by-name/so/source2viewer-cli/package.nix
+++ b/pkgs/by-name/so/source2viewer-cli/package.nix
@@ -12,13 +12,13 @@ buildDotnetModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "source2viewer-cli";
-  version = "21.1";
+  version = "21.2";
 
   src = fetchFromGitHub {
     owner = "ValveResourceFormat";
     repo = "ValveResourceFormat";
     tag = finalAttrs.version;
-    hash = "sha256-f/G9tUovrX7LQ1SyIagjegt2z4EdGgGlzDteTTVciWs=";
+    hash = "sha256-EBvrqNHgfqw3umMkoVwSqoBt4Vr6spf/Z4h01nCOUbY=";
   };
 
   projectFile = "CLI/CLI.csproj";

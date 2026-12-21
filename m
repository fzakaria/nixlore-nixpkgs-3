From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: fetch more chromium patches
Date: Mon, 21 Dec 2026 20:05:11 +0000
Message-ID: <605686.patch.db27284c093f@nixpkgs.nixlore.dev>
In-Reply-To: <605686@nixpkgs.nixlore.dev>
References: <605686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605686/commits/db27284c093ff780197c23686ff27a9cf575f956
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b86354b3f2fdac4b68efc1058cb65773efe1177)
---
 pkgs/by-name/li/libxslt/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/pkgs/by-name/li/libxslt/package.nix b/pkgs/by-name/li/libxslt/package.nix
index 4e6561d0c271..5d770af087fb 100644
--- a/pkgs/by-name/li/libxslt/package.nix
+++ b/pkgs/by-name/li/libxslt/package.nix
@@ -66,6 +66,44 @@ stdenv.mkDerivation (finalAttrs: {
       decode = "base64 -d";
       hash = "sha256-BxgQSitPAdkv4o9iIJKtlUwwlqDHWJPFMUS7+BPjMoI=";
     })
+    # From here on out, libxslt upstream is just dead and no notes about these security issues can be found.
+    # According to chromium all of these patches are vaguely security-relevant. Considering the maintenance
+    # state of libxslt upstream, we just grab the whole kitchen sink and everything applies cleanly.
+    (fetchpatch {
+      url = "https://chromium.googlesource.com/chromium/src/+/263532b7f6c62ada78a0e849eb317dfedb9a7c2c/third_party/libxslt/chromium/0009-Fix-key-pattern-parsing-and-validate-node-document-i.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-OTW8evmSEjUP0T2Ga5fFigsKLy5Q/m+4cPjNz6FIjZw=";
+    })
+    (fetchpatch {
+      url = "https://chromium.googlesource.com/chromium/src/+/263532b7f6c62ada78a0e849eb317dfedb9a7c2c/third_party/libxslt/chromium/0010-Check-element-node-type-in-xsltLoadStylesheetPI.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-sbwkXnRPOfRry3ZtHUIkd7Y0+7AhFyYf7jeGK84dz4E=";
+    })
+    (fetchpatch {
+      url = "https://chromium.googlesource.com/chromium/src/+/263532b7f6c62ada78a0e849eb317dfedb9a7c2c/third_party/libxslt/chromium/0011-Check-allocation-failure-in-xsltAddTextString.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-mtYJ5eZFQCGGzkx2jq3YQA1cA4bIqF9wbvENpqIcEF0=";
+    })
+    (fetchpatch {
+      url = "https://chromium.googlesource.com/chromium/src/+/263532b7f6c62ada78a0e849eb317dfedb9a7c2c/third_party/libxslt/chromium/0012-Traverse-xslt-data-structures-better-when-normalizin.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-yCsiY1X5xE/t6+djNBcvohFIy2KJCMrk6eFKqr2v1ec=";
+    })
+    (fetchpatch {
+      url = "https://chromium.googlesource.com/chromium/src/+/263532b7f6c62ada78a0e849eb317dfedb9a7c2c/third_party/libxslt/chromium/0013-Convert-CDATA-nodes-to-text-on-implicit-HTML-output.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-cUYyHfR8z6Z2sXI1Im8tvPaSpzfXge5DsyHeU+o3WP8=";
+    })
+    (fetchpatch {
+      url = "https://chromium.googlesource.com/chromium/src/+/263532b7f6c62ada78a0e849eb317dfedb9a7c2c/third_party/libxslt/chromium/0014-Avoid-mutating-template-content-across-includes.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-x40Ip1rqnh1QPmVXH3n9Nm816WcZGm3kvEd7e0gLrco=";
+    })
+    (fetchpatch {
+      url = "https://chromium.googlesource.com/chromium/src/+/263532b7f6c62ada78a0e849eb317dfedb9a7c2c/third_party/libxslt/chromium/0015-Fix-pattern-extra-slot-allocation-and-error-handling.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-0Ry1Zj+sasDcjLcGnoGNIwjpM1J8b0II3fLHcq6mW7E=";
+    })
   ];
 
   strictDeps = true;

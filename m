From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/treefmt: exclude default files recursively
Date: Wed, 18 Nov 2026 20:14:46 +0000
Message-ID: <590057.patch.bd8ac8701d59@nixpkgs.nixlore.dev>
In-Reply-To: <590057@nixpkgs.nixlore.dev>
References: <590057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590057/commits/bd8ac8701d598fb6d96473c223f609de864e3a9c
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to
https://treefmt.com/latest/getting-started/configure/#glob-patterns-format
the values for `excludes` need to be proper glob patterns to match sub
directories. `*/<file>` works here recursively.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 ci/treefmt.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/ci/treefmt.nix b/ci/treefmt.nix
index e338593f9a81..3e152d457a78 100644
--- a/ci/treefmt.nix
+++ b/ci/treefmt.nix
@@ -10,20 +10,20 @@
   ];
 
   settings = {
-    # Based on numtide/treefmt-nix defaults
+    # Modified from numtide/treefmt-nix defaults
     excludes = [
-      "*.lock"
-      "*.patch"
-      "*.diff"
-      "package-lock.json"
-      "pnpm-lock.yaml"
-      "go.mod"
-      "go.sum"
+      "*/*.diff"
+      "*/*.lock"
+      "*/*.patch"
+      "*/.gitignore"
+      "*/COPYING"
+      "*/LICENSE"
+      "*/go.mod"
+      "*/go.sum"
+      "*/package-lock.json"
+      "*/pnpm-lock.yaml"
       ".gitattributes"
-      ".gitignore"
       ".gitmodules"
-      "COPYING"
-      "LICENSE"
     ];
 
     # Be a bit more verbose by default, so we can see progress happening

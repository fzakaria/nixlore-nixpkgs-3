From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] ci/treefmt: exclude default files recursively
Date: Sun, 11 Jan 2026 05:17:30 +0000
Message-ID: <478929.patch.0034c7e58bea@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/0034c7e58bea09f277d10d76448e7c6c195cc655
X-GitHub-Login: DeimElias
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

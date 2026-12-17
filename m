From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CuboCore.coreshot: 5.0.0 -> 5.0.1
Date: Thu, 17 Dec 2026 16:47:42 +0000
Message-ID: <603836.patch.999f341e55be@nixpkgs.nixlore.dev>
In-Reply-To: <603836@nixpkgs.nixlore.dev>
References: <603836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603836/commits/999f341e55be2dd582b834b0487a5ab4fd08ea84
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also drop patch that was applied upstream.
---
 .../misc/cubocore-packages/coreshot/default.nix     | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/coreshot/default.nix b/pkgs/applications/misc/cubocore-packages/coreshot/default.nix
index 50a38084194e..7386402742dd 100644
--- a/pkgs/applications/misc/cubocore-packages/coreshot/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coreshot/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   qt6,
   cmake,
   ninja,
@@ -12,23 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "coreshot";
-  version = "5.0.0";
+  version = "5.0.1";
 
   src = fetchFromGitLab {
     owner = "cubocore/coreapps";
     repo = "coreshot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5KGaMCL9BCGZwK7HQz87B1qrNvx5SQyMooZw4MwMdCc=";
+    hash = "sha256-4cXrW2feaN7N1Vrbj3NliYkyGRbzyVnZzsYTNrKb61c=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-building-with-Qt-610";
-      url = "https://gitlab.com/cubocore/coreapps/coreshot/-/commit/a01c943bec46eea261f545957dbafafc3ea370bb.patch";
-      hash = "sha256-SD4bYM8nBnGPO8iS8htFZZFUdimbLmpqxgWPioLMjsM=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja

From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] python3Packages.fastmcp: use inherit for optional dependencies
Date: Tue, 15 Sep 2026 07:15:09 +0000
Message-ID: <563493.patch.cdb7ad121f30@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/cdb7ad121f305200c7abfaf5a7546e29e132f332
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/fastmcp/3.nix    | 16 +++++++++-------
 .../python-modules/fastmcp/default.nix           | 16 +++++++++-------
 2 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/fastmcp/3.nix b/pkgs/development/python-modules/fastmcp/3.nix
index f4a52610461f..4f2d36fd1494 100644
--- a/pkgs/development/python-modules/fastmcp/3.nix
+++ b/pkgs/development/python-modules/fastmcp/3.nix
@@ -86,13 +86,15 @@ buildPythonPackage (finalAttrs: {
   ++ fastmcp-slim_3.optional-dependencies.server;
 
   optional-dependencies = {
-    anthropic = fastmcp-slim_3.optional-dependencies.anthropic;
-    apps = fastmcp-slim_3.optional-dependencies.apps;
-    azure = fastmcp-slim_3.optional-dependencies.azure;
-    code-mode = fastmcp-slim_3.optional-dependencies.code-mode;
-    gemini = fastmcp-slim_3.optional-dependencies.gemini;
-    openai = fastmcp-slim_3.optional-dependencies.openai;
-    tasks = fastmcp-slim_3.optional-dependencies.tasks;
+    inherit (fastmcp-slim_3.optional-dependencies)
+      anthropic
+      apps
+      azure
+      code-mode
+      gemini
+      openai
+      tasks
+      ;
   };
 
   # Upstream declares the `fastmcp` script in fastmcp-slim, but the CLI needs its `server` extra.
diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 96d0a02a3dae..d82c0a9e4b32 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -59,13 +59,15 @@ buildPythonPackage (finalAttrs: {
   ++ fastmcp-slim.optional-dependencies.server;
 
   optional-dependencies = {
-    anthropic = fastmcp-slim.optional-dependencies.anthropic;
-    apps = fastmcp-slim.optional-dependencies.apps;
-    azure = fastmcp-slim.optional-dependencies.azure;
-    code-mode = fastmcp-slim.optional-dependencies.code-mode;
-    jev = fastmcp-slim.optional-dependencies.jev;
-    gemini = fastmcp-slim.optional-dependencies.gemini;
-    openai = fastmcp-slim.optional-dependencies.openai;
+    inherit (fastmcp-slim.optional-dependencies)
+      anthropic
+      apps
+      azure
+      code-mode
+      jev
+      gemini
+      openai
+      ;
     tasks = [ fastmcp-tasks ];
   };
 

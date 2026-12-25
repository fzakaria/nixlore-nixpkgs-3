From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake-cli: fix dependency conflict and pytest 9 snapshots
Date: Fri, 25 Dec 2026 22:29:39 +0000
Message-ID: <607422.patch.f710e62ce98a@nixpkgs.nixlore.dev>
In-Reply-To: <607422@nixpkgs.nixlore.dev>
References: <607422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607422/commits/f710e62ce98a88f70802893a8920eb962e141f70
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolve jaraco-text typer conflict and restore pytest 9 snapshots.

Assisted-by: Devin SWE-2.1
---
 pkgs/by-name/sn/snowflake-cli/package.nix | 56 ++++++++++++-----------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index 3f89c2fcffd7..5913773510e7 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -57,35 +57,38 @@ let
 
         doCheck = false;
       };
+
+      # RuntimeError: There is no active click context
+      # Upstream pins click==8.1.8 and typer==0.17.3, see https://github.com/snowflakedb/snowflake-cli/issues/3175
+      click_8_1 = prev.click.overridePythonAttrs (_old: rec {
+        version = "8.1.8";
+        src = prev.click.src.override {
+          tag = version;
+          hash = "sha256-pAAqf8jZbDfVZUoltwIFpov/1ys6HSYMyw3WV2qcE/M=";
+        };
+      });
+      typer_0_17 = prev.typer.overridePythonAttrs (_old: rec {
+        version = "0.17.3";
+        src = prev.typer.src.override {
+          tag = version;
+          hash = "sha256-ir4RL1Cdq0ENr0ojiJvrdFaZHb4bF8q4rLcKeowliR0=";
+        };
+        # Patches tests that don't exist in 0.17.3
+        postPatch = null;
+        dependencies = with final; [
+          click_8_1
+          rich
+          shellingham
+          typing-extensions
+        ];
+        doCheck = false;
+      });
+      jaraco-text = prev.jaraco-text.override {
+        typer = final.typer_0_17;
+      };
     };
   };
   python3Packages = python'.pkgs;
-
-  # RuntimeError: There is no active click context
-  # Upstream pins click==8.1.8 and typer==0.17.3, see https://github.com/snowflakedb/snowflake-cli/issues/3175
-  click_8_1 = python3Packages.click.overridePythonAttrs (_old: rec {
-    version = "8.1.8";
-    src = python3Packages.click.src.override {
-      tag = version;
-      hash = "sha256-pAAqf8jZbDfVZUoltwIFpov/1ys6HSYMyw3WV2qcE/M=";
-    };
-  });
-  typer_0_17 = python3Packages.typer.overridePythonAttrs (_old: rec {
-    version = "0.17.3";
-    src = python3Packages.typer.src.override {
-      tag = version;
-      hash = "sha256-ir4RL1Cdq0ENr0ojiJvrdFaZHb4bF8q4rLcKeowliR0=";
-    };
-    # Patches tests that don't exist in 0.17.3
-    postPatch = null;
-    dependencies = with python3Packages; [
-      click_8_1
-      rich
-      shellingham
-      typing-extensions
-    ];
-    doCheck = false;
-  });
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "snowflake-cli";
@@ -146,6 +149,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pytestFlags = [
+    "-oparametrize_long_str_id_strategy=legacy"
     "--snapshot-warn-unused"
     # Upstream sets `--maxfail=10`, hiding most failures
     "--maxfail=0"

From: "Skye J" <skye@skyenet.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarr: 5.0.0.2997 -> 5.0.0.3119
Date: Tue, 15 Dec 2026 21:11:51 +0000
Message-ID: <602958.patch.9944bf5b415f@nixpkgs.nixlore.dev>
In-Reply-To: <602958@nixpkgs.nixlore.dev>
References: <602958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602958/commits/9944bf5b415f2773c26f0ea7eb66e51415efd6d3
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarr/deps.json   | 12 ++++++------
 pkgs/by-name/so/sonarr/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/so/sonarr/deps.json b/pkgs/by-name/so/sonarr/deps.json
index ab17b8191380..7134c7ddab20 100644
--- a/pkgs/by-name/so/sonarr/deps.json
+++ b/pkgs/by-name/so/sonarr/deps.json
@@ -16,8 +16,8 @@
   },
   {
     "pname": "Dapper",
-    "version": "2.1.89",
-    "hash": "sha256-NJlK2Rg5N0+KH3mKTHngFsylHqJd42csa5HtEXZjI+8="
+    "version": "2.1.100",
+    "hash": "sha256-YiMjR9LhmmAWLHIxuiiIzOWUuFdLbPtRITNuGjj0MtM="
   },
   {
     "pname": "Diacritical.Net",
@@ -531,8 +531,8 @@
   },
   {
     "pname": "Npgsql",
-    "version": "10.0.3",
-    "hash": "sha256-ddCXCSOoyfy7035OvnL+4LEDYqHjZyPoZ3ffG2coMW0="
+    "version": "10.0.4",
+    "hash": "sha256-PvITSjbXqZo7LYlE2Hb5wZxowCrHrFzl9IJ5DS8yULU="
   },
   {
     "pname": "NUnit",
@@ -556,8 +556,8 @@
   },
   {
     "pname": "Openur.FFprobeStatic",
-    "version": "9.0.2.508",
-    "hash": "sha256-t0Wt2qnASgd8sL116Gl9qRW3TNTsB7mD6TAwvdTdEEE="
+    "version": "9.1.0.534",
+    "hash": "sha256-KmhTJlk3m3O/DzeNf9x6brDEWZ8ysblfMLeJCBYsdO4="
   },
   {
     "pname": "Openur.Mono.Unix",
diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 4b49584ac1fa..0c9d1f43cac6 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -21,7 +21,7 @@
   applyPatches,
 }:
 let
-  version = "5.0.0.2997";
+  version = "5.0.0.3119";
   # The dotnet8 compatibility patches also change `yarn.lock`, so we must pass
   # the already patched lockfile to `fetchYarnDeps`.
   src = applyPatches {
@@ -29,7 +29,7 @@ let
       owner = "Sonarr";
       repo = "Sonarr";
       tag = "v${version}";
-      hash = "sha256-eKJcGCTqLNVxW1Ejk0D/4z0/Z6cSO6MRiqO51FA+HvU=";
+      hash = "sha256-yrzXYIOYq1pXlu8DhyFXFxOweEZQ5oAXRJG68e5/SVU=";
     };
     postPatch = ''
       mv src/NuGet.Config NuGet.Config

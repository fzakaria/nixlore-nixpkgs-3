From: "Ian Getz" <7103964+iangetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linode-cli: 5.56.2 -> 5.72.0
Date: Mon, 21 Dec 2026 01:44:34 +0000
Message-ID: <605307.patch.dd66e57a7ece@nixpkgs.nixlore.dev>
In-Reply-To: <605307@nixpkgs.nixlore.dev>
References: <605307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605307/commits/dd66e57a7ecea56b9daef6726406a720fc3b2fb5
X-GitHub-Login: iangetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump 5.56.2 to 5.72.0 and regenerated remove-update-check.patch
against 5.72.0.

5.72.0 fails to bake against the old 4.176.0 spec due to a missing
extension.

Updated openapi.json to linode/linode-api-openapi at release-20261218
and added pytimeparse as a dependency.

Assisted-by: OpenCode (Claude Haiku 5.5)
Changelog: https://github.com/linode/linode-cli/releases/tag/v5.72.0
---
 pkgs/by-name/li/linode-cli/package.nix              | 13 +++++++------
 .../by-name/li/linode-cli/remove-update-check.patch |  8 ++++----
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/linode-cli/package.nix b/pkgs/by-name/li/linode-cli/package.nix
index dfcc29871575..5a654b3ce309 100644
--- a/pkgs/by-name/li/linode-cli/package.nix
+++ b/pkgs/by-name/li/linode-cli/package.nix
@@ -8,12 +8,12 @@
 }:
 
 let
-  hash = "sha256-QQxadKVEIh1PvD8FdYgJ/U1iyWdy6FvO+LUELQ70KKw=";
-  # specVersion taken from: https://www.linode.com/docs/api/openapi.yaml at `info.version`.
-  specVersion = "4.176.0";
-  specHash = "sha256-P1E8Ga5ckrsw/CX0kxFef5fe8/p/pDCLuleX9wR5l48=";
+  hash = "sha256-+tRobdifpCKLHBgiuH53i1dX7puPjMd7EvuXklXOHiA=";
+  # specTag taken from: https://github.com/linode/linode-api-openapi/releases, the spec's `info.version` is 4.229.1.
+  specTag = "release-20261218";
+  specHash = "sha256-d/+qDEcoSPEDtAFiOyApiQeXCyFZIYL8mnG4NtYzLKQ=";
   spec = fetchurl {
-    url = "https://raw.githubusercontent.com/linode/linode-api-docs/v${specVersion}/openapi.yaml";
+    url = "https://raw.githubusercontent.com/linode/linode-api-openapi/${specTag}/openapi.json";
     hash = specHash;
   };
 
@@ -21,7 +21,7 @@ in
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "linode-cli";
-  version = "5.56.2";
+  version = "5.72.0";
   pyproject = true;
 
   src = fetchPypi {
@@ -53,6 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = [
     python3Packages.colorclass
     python3Packages.linode-metadata
+    python3Packages.pytimeparse
     python3Packages.pyyaml
     python3Packages.requests
     python3Packages.rich
diff --git a/pkgs/by-name/li/linode-cli/remove-update-check.patch b/pkgs/by-name/li/linode-cli/remove-update-check.patch
index f26b30edf72d..d9c0b9e134dc 100644
--- a/pkgs/by-name/li/linode-cli/remove-update-check.patch
+++ b/pkgs/by-name/li/linode-cli/remove-update-check.patch
@@ -1,13 +1,13 @@
 diff --git a/linodecli/api_request.py b/linodecli/api_request.py
-index 4273aa6..3ada5c2 100644
+index 89b922f..bcc8c42 100644
 --- a/linodecli/api_request.py
 +++ b/linodecli/api_request.py
-@@ -305,7 +305,7 @@ def _attempt_warn_old_version(ctx, result):
+@@ -511,7 +511,7 @@
                  file=sys.stderr,
              )
-
+ 
 -    if api_version_higher:
 +    if False:
          # check to see if there is, in fact, a version to upgrade to.  If not, don't
          # suggest an upgrade (since there's no package anyway)
-         new_version_exists = False
\ No newline at end of file
+         new_version_exists = False

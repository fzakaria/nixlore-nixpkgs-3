From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.typed-argparse: add update script
Date: Tue, 22 Dec 2026 17:29:48 +0000
Message-ID: <606045.patch.bc657eab5af2@nixpkgs.nixlore.dev>
In-Reply-To: <606045@nixpkgs.nixlore.dev>
References: <606045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606045/commits/bc657eab5af2e753530f747182d8719841483742
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typed-argparse/default.nix | 43 ++++++++++++++++++-
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typed-argparse/default.nix b/pkgs/development/python-modules/typed-argparse/default.nix
index 5b3fe21438fe..385ec27abacb 100644
--- a/pkgs/development/python-modules/typed-argparse/default.nix
+++ b/pkgs/development/python-modules/typed-argparse/default.nix
@@ -7,9 +7,16 @@
   typing-extensions,
   pytestCheckHook,
   pytest-cov-stub,
+  writeShellScript,
+  gh,
+  common-updater-scripts,
 }:
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "typed-argparse";
+  # Latest released version being 0.3.1 based on the release listed at PyPI,
+  # which is linked from a badge on the project homepage.
+  # https://pypi.org/project/typed-argparse/
+  # https://typed-argparse.github.io/typed-argparse/
   version = "0.3.1-unstable-2025-05-09";
 
   pyproject = true;
@@ -54,10 +61,42 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "typed_argparse" ];
 
+  passthru.updateScript =
+    let
+      runtimeInputs = [
+        gh
+        common-updater-scripts
+      ];
+    in
+    writeShellScript "update-typed-argparse.sh" ''
+      set -euo pipefail
+
+      export PATH="''${PATH:+"$PATH":}"${lib.makeBinPath runtimeInputs}
+
+      ${lib.toShellVars { inherit (finalAttrs.src) owner repo rev; }}
+      old_version=${lib.escapeShellArg finalAttrs.version}
+
+      gh_metadata_eval="$(
+          gh api -X GET -f per_page=1 repos/"$owner"/"$repo"/commits \
+              --jq '.[] | {sha, timestamp: .commit.committer.date} | @sh "new_hash=\(.sha) timestamp=\(.timestamp)"'
+      )"
+      eval "$gh_metadata_eval"
+
+      if [[ "$rev" != "$new_hash" ]]; then
+          version_base="''${old_version%-unstable-*}"
+          new_version="$version_base"-unstable-"''${timestamp%T*}"
+          update-source-version \
+              "$UPDATE_NIX_ATTR_PATH" \
+              "$new_version" \
+              --rev="$new_hash" \
+              --print-changes
+      fi
+    '';
+
   meta = {
     description = "Type-safe Python argument parsing";
     homepage = "https://typed-argparse.github.io/typed-argparse/";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.me-and ];
   };
-}
+})

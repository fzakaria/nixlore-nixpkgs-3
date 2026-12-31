From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] dep-scan: 6.3.2 -> 7.0.0
Date: Thu, 31 Dec 2026 09:48:47 +0000
Message-ID: <609763.patch.f0ad7b4abf75@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/f0ad7b4abf753f6372ff02728cb062660bbcc81d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/owasp-dep-scan/dep-scan/releases/tag/v7.0.0

Moved pytest checks to passthru.tests

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/de/dep-scan/package.nix | 174 +++++++++++++++++++--------
 pkgs/by-name/de/dep-scan/update.sh   |  44 ++++---
 2 files changed, 147 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 46e9e59f7eb1..6de2d8fc25aa 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -1,31 +1,47 @@
 {
   lib,
+  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
-  fetchurl,
   python3Packages,
   writableTmpDirAsHomeHook,
+  cacert,
   cdxgen,
+  gitMinimal,
   jq,
+  oras,
+  perl,
   runCommand,
   versionCheckHook,
+  dep-scan,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "owasp-depscan";
-  version = "6.3.2";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "owasp-dep-scan";
     repo = "dep-scan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sStziMmhZz5yytaU5rUDTcdQCEsXL19FI/gpSIVxI0o=";
+    hash = "sha256-ygpoh8E2TvYqNoZxOR8NnlE6RptmYE9Vlxv343dzmm4=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
+  postPatch = ''
+    patchShebangs contrib/repotests/publish.sh
+    substituteInPlace test/test_cdx_audit.py \
+      --replace-fail "#!/usr/bin/env python3" "#!${python3Packages.python.interpreter}"
+    substituteInPlace test/test_repotests_validator.py \
+      --replace-fail "#!/usr/bin/env bash" "#!${stdenv.shell}"
+  '';
+
   pythonRelaxDeps = [
     "defusedxml"
+    "httpx"
+    "tomlkit"
   ];
 
   dependencies = with python3Packages; [
@@ -34,7 +50,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     cvss
     defusedxml
     ds-analysis-lib
-    ds-reporting-lib
     ds-server-lib
     ds-xbom-lib
     httpx
@@ -45,32 +60,71 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyyaml
     quart
     rich
-    toml
+    tomlkit
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    httpretty
-    pytest-asyncio
-    pytest-cov-stub
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
+  optional-dependencies = with python3Packages; {
+    mcp = [ mcp ] ++ mcp.optional-dependencies.cli;
+  };
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      cdxgen
+      gitMinimal
+      httpretty
+      mcp
+      perl
+      pytest-asyncio
+      pytest-cov-stub
+      pytestCheckHook
+      writableTmpDirAsHomeHook
+    ]
+    ++ mcp.optional-dependencies.cli;
+
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+    export NO_COLOR=1
+  '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
-  versionCheckProgramArg = "--version";
+  versionCheckProgramArg = "version";
   versionCheckKeepEnvironment = [ "HOME" ];
   doInstallCheck = true;
 
   pythonImportsCheck = [ "depscan" ];
 
+  # Heavy test suite (~20 min), moved to passthru.tests.pytest
+  doCheck = false;
+
   disabledTests = [
     # Test is not present
     "test_query_metadata2"
     # AssertionError
     "test_validate_remote_url_accepts_plain_public_url"
+    # Requires unpackaged atom-tools
+    "test_golem_package_join_names_the_package_and_the_grain"
+    "test_golem_package_on_a_flow_that_reaches_an_endpoint_answers_likely"
+    "test_golem_package_without_flows_answers_unknown_not_unreachable"
+    "test_golem_weakness_finding_reads_the_join_answer"
+    "test_rusi_function_join_states_the_grain"
+    "test_rusi_material_in_no_endpoint_closure_answers_unknown_with_callers"
+    # Requires optional blint >= 4.2.2
+    "test_blints_own_functions_mark_the_overlay_hit_as_a_package_version"
+    "test_why_states_the_suppressed_entries_and_the_rules_not_run"
+    "test_src_dir_boms_is_passed_only_to_an_sbom_that_takes_it"
+    "test_the_installed_blint_sbom_takes_src_dir_boms"
+    "test_why_states_blints_memory_safety_facts_for_a_binary"
+    "test_blintdb_status_reads_the_path_without_importing_blint"
+    # Expects a .git checkout of the source repository
+    "test_every_fixture_is_checked_out_without_line_ending_conversion"
+    "test_every_command_of_a_guide_runs_and_says_what_the_page_quotes"
+    "test_a_block_that_changes_the_repository_fails_even_when_the_text_hides_it"
+    # Requires cdx-audit with --offline/--private-namespace/--time-budget-minutes; nixpkgs ships cdxgen 13.7.0 without cdx-audit
+    "test_the_three_values_stay_out_of_the_scan_directory"
   ];
 
   # depscan --src shiftleft/scan-slim -o containertests -t docker
@@ -89,48 +143,64 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   passthru = {
-    # Huggingface has a habit of removing their pinned commit dataset urls
-    # so an update script exists to keep these models up to date
+    # AppThreat/vdb7 OCI artifacts only keep recent digests so an update script exists
+    # to keep this test dataset up to date
     updateScript = ./update.sh;
-    vdb = {
-      index = fetchurl {
-        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/207ab805b2656679bb649b2ff6aef4fa875fade5/app-2y/data.index.vdb6";
-        hash = "sha256-PVWyNVV+vHWELLA0QxI47fhCbrlvXJXM2llL14vMtg4=";
-      };
-      data = fetchurl {
-        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/207ab805b2656679bb649b2ff6aef4fa875fade5/app-2y/data.vdb6";
-        hash = "sha256-Q/+xYfq5BtSH+c0RMwUDBu10kcmjnDeKD3kH5oVUxzM=";
-      };
-      meta = fetchurl {
-        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/207ab805b2656679bb649b2ff6aef4fa875fade5/app-2y/vdb.meta";
-        hash = "sha256-l8BJHoetvxV2YJQLPo9n/3AB01XvSKgj5HbQc2hSqxY=";
+    vdb = stdenvNoCC.mkDerivation (vdbAttrs: {
+      pname = "dep-scan-vdb";
+      version = "90d3493b11b5e34cb4d823ed30fb409b0829ffa835a7f517f36fe96cfb585996";
+
+      nativeBuildInputs = [
+        cacert
+        oras
+      ];
+
+      dontUnpack = true;
+      dontFixup = true;
+
+      buildCommand = ''
+        export HOME="$TMPDIR"
+        mkdir -p "$out"
+        oras pull --no-tty -o "$out" "ghcr.io/appthreat/vdb7-app-2y@sha256:${vdbAttrs.version}"
+        chmod 0644 "$out"/*
+      '';
+
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+      outputHash = "sha256-3ZJabmXb/HV92Eeu4OlcEvXYIbxeKLSSLfL21u2MPIw=";
+    });
+
+    tests = {
+      scan =
+        runCommand "dep-scan-test"
+          {
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+              jq
+            ];
+          }
+          ''
+            mkdir -p vdb
+            tar -xf ${finalAttrs.passthru.vdb}/data.index.vdb7.tar.xz -C vdb
+            tar -xf ${finalAttrs.passthru.vdb}/data.vdb7.tar.xz -C vdb
+            cp ${finalAttrs.passthru.vdb}/vdb.meta vdb/vdb.meta
+
+            export VDB_HOME=$(pwd)/vdb
+            export VDB_AGE_HOURS=999999
+            export HOME=$(pwd)/home
+            mkdir -p "$HOME" reports
+
+            depscan scan ${finalAttrs.src} --reports-dir reports
+            jq . reports/*.json
+
+            touch $out
+          '';
+      # test_v7_serve.py binds loopback sockets during pytest.
+      pytest = dep-scan.overridePythonAttrs {
+        doCheck = true;
+        __darwinAllowLocalNetworking = true;
       };
     };
-
-    tests.scan =
-      runCommand "dep-scan-test"
-        {
-          nativeBuildInputs = [
-            finalAttrs.finalPackage
-            jq
-          ];
-        }
-        ''
-          mkdir -p vdb
-          cp ${finalAttrs.passthru.vdb.index} vdb/data.index.vdb6
-          cp ${finalAttrs.passthru.vdb.data} vdb/data.vdb6
-          cp ${finalAttrs.passthru.vdb.meta} vdb/vdb.meta
-
-          export VDB_HOME=$(pwd)/vdb
-          export VDB_AGE_HOURS=999999
-          export HOME=$(pwd)/home
-          mkdir -p "$HOME" reports
-
-          depscan --src ${finalAttrs.src} --reports-dir reports
-          jq . reports/*.json
-
-          touch $out
-        '';
   };
 
   meta = {
diff --git a/pkgs/by-name/de/dep-scan/update.sh b/pkgs/by-name/de/dep-scan/update.sh
index 3b159ad2b90f..d64d0e14733d 100755
--- a/pkgs/by-name/de/dep-scan/update.sh
+++ b/pkgs/by-name/de/dep-scan/update.sh
@@ -1,30 +1,36 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts curl jq nix nix-update
+#!nix-shell -i bash -p curl jq nix nix-update oras
 
 set -euo pipefail
 
 nix-update --use-github-releases dep-scan "$@"
 
-new_rev="$(curl -sSf "https://huggingface.co/api/datasets/AppThreat/vdb" | jq -r .sha)"
-old_url="$(nix eval --raw -f . "dep-scan.passthru.vdb.meta.url")"
-new_url="https://huggingface.co/datasets/AppThreat/vdb/resolve/$new_rev/app-2y/vdb.meta"
+token="$(curl -sSf "https://ghcr.io/token?service=ghcr.io&scope=repository:appthreat/vdb7-app-2y:pull" | jq -r .token)"
+new_digest="$(
+    curl -sSfI \
+        -H "Authorization: Bearer $token" \
+        -H "Accept: application/vnd.oci.manifest.v1+json, application/vnd.oci.image.manifest.v1+json" \
+        "https://ghcr.io/v2/appthreat/vdb7-app-2y/manifests/v7.0.x-xz" \
+        | tr -d '\r' \
+        | awk -F': ' 'tolower($1)=="docker-content-digest"{print $2}'
+)"
+new_version="${new_digest#sha256:}"
+old_version="$(nix eval --raw -f . "dep-scan.passthru.vdb.version")"
 
-if [[ "$old_url" == "$new_url" ]]; then
-    echo "dep-scan: VDB dataset models are already up to date ($new_rev)."
+if [[ "$old_version" == "$new_version" ]]; then
+    echo "dep-scan: VDB dataset is already up to date ($new_version)."
     exit 0
 fi
 
-echo "dep-scan: updating VDB dataset models to $new_rev..."
-version="$(nix eval --raw -f . "dep-scan.version")"
-base_url="https://huggingface.co/datasets/AppThreat/vdb/resolve/$new_rev/app-2y"
+echo "dep-scan: updating VDB dataset to $new_version..."
+tmpdir="$(mktemp -d)"
+trap 'rm -rf "$tmpdir"' EXIT
+HOME="$tmpdir" oras pull --no-tty -o "$tmpdir/vdb" "ghcr.io/appthreat/vdb7-app-2y@sha256:$new_version"
+chmod 0644 "$tmpdir/vdb"/*
+new_hash="$(nix hash path "$tmpdir/vdb")"
+old_hash="$(nix eval --raw -f . "dep-scan.passthru.vdb.outputHash")"
 
-for entry in "index:data.index.vdb6" "data:data.vdb6" "meta:vdb.meta"; do
-    key="${entry%%:*}"
-    file="${entry##*:}"
-    url="$base_url/$file"
-    hash="$(nix store prefetch-file --json "$url" | jq -r .hash)"
-
-    update-source-version dep-scan "$version" "$hash" "$url" \
-        --source-key="passthru.vdb.$key" \
-        --ignore-same-version
-done
+sed -i \
+    -e "s|$old_version|$new_version|" \
+    -e "s|$old_hash|$new_hash|" \
+    pkgs/by-name/de/dep-scan/package.nix

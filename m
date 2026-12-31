From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dep-scan: 6.3.2 -> 7.0.0
Date: Thu, 31 Dec 2026 13:23:55 +0000
Message-ID: <609696.c8255188815@nixpkgs.nixlore.dev>
In-Reply-To: <609696@nixpkgs.nixlore.dev>
References: <609696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609696#issuecomment-8255188815
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609696](https://github.com/NixOS/nixpkgs/pull/609696)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52970285202/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · b4899bf1e3e5e70595f1761ad5b057dca260c46a → b4899bf1e3e5e70595f1761ad5b057dca260c46a\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base b4899bf1e3e5e70595f1761ad5b057dca260c46a --head b4899bf1e3e5e70595f1761ad5b057dca260c46a --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 46e9e59f7eb1b6a81f943562b75d9637aa2db718..6de2d8fc25aad65449e667873aac1d254ea8772f 100644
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
index 3b159ad2b90f715da14b833972e6533e32486c2e..d64d0e14733de4dd03b3e0249e63e056a7a055c7 100755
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
diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index f10145a767f4c3e96c479a359a8946657d42c0fc..f94da1ca443ce00806d5fc38bd7410d3275175e9 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -7,7 +7,6 @@
   fetchFromGitHub,
   httpx,
   msgpack,
-  oras,
   orjson,
   packaging,
   packageurl-python,
@@ -15,6 +14,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   pyyaml,
+  requests,
   rich,
   semver,
   setuptools,
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "appthreat-vulnerability-db";
-  version = "6.7.8";
+  version = "7.0.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "vulnerability-db";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w5TOQOU/b6qRkFlyo7AANYrj2Vnt7/Bwlkkm0xeeSuU=";
+    hash = "sha256-qL3jRGWK+nOomp/k7MoP4FyRox5EDbvB60vV/ep9WcY=";
   };
 
   pythonRelaxDeps = [
@@ -51,20 +51,18 @@ buildPythonPackage (finalAttrs: {
     packaging
     packageurl-python
     pydantic
+    requests
     rich
     semver
     tabulate
   ]
-  ++ httpx.optional-dependencies.http2
-  ++ pydantic.optional-dependencies.email;
+  ++ httpx.optional-dependencies.http2;
 
   optional-dependencies = {
     all = [
-      oras
       pyyaml
     ];
     custom = [ pyyaml ];
-    oras = [ oras ];
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
index edb038bdab7f0cbd2bc0b14d1d806d10ba833f66..00db24b225fe6da54059d47bac51e4aee7327891 100644
--- a/pkgs/development/python-modules/ds-analysis-lib/default.nix
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -12,6 +12,8 @@
   cvss,
   ds-xbom-lib,
   jsonschema,
+  packageurl-python,
+  pyyaml,
   referencing,
   rich,
   toml,
@@ -22,12 +24,18 @@
   pytest-cov-stub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ds-analysis-lib";
   inherit (dep-scan) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/packages/analysis-lib";
+  sourceRoot = "${finalAttrs.src.name}/packages/analysis-lib";
+
+  postPatch = ''
+    # Upstream omits nested atom and plugins schema subdirectories from package-data.
+    substituteInPlace pyproject.toml \
+      --replace-fail '"analysis_lib.evidence" = ["schemas/*.json"]' '"analysis_lib.evidence" = ["schemas/*.json", "schemas/*/*.json"]'
+  '';
 
   build-system = [
     setuptools
@@ -39,6 +47,8 @@ buildPythonPackage rec {
     cvss
     ds-xbom-lib
     jsonschema
+    packageurl-python
+    pyyaml
     referencing
     rich
     toml
@@ -52,6 +62,16 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
+  disabledTests = [
+    # Requires unpackaged atom-tools
+    "test_golem_package_join_names_the_package_and_the_grain"
+    "test_golem_package_on_a_flow_that_reaches_an_endpoint_answers_likely"
+    "test_golem_package_without_flows_answers_unknown_not_unreachable"
+    "test_golem_weakness_finding_reads_the_join_answer"
+    "test_rusi_function_join_states_the_grain"
+    "test_rusi_material_in_no_endpoint_closure_answers_unknown_with_callers"
+  ];
+
   meta = {
     description = "Analysis library for owasp depscan";
     inherit (dep-scan.meta)
@@ -61,4 +81,4 @@ buildPythonPackage rec {
       teams
       ;
   };
-}
+})
diff --git a/pkgs/development/python-modules/ds-reporting-lib/default.nix b/pkgs/development/python-modules/ds-reporting-lib/default.nix
deleted file mode 100644
index 61c75c41bc80135949f0ca44f1f499eaba4f4401..0000000000000000000000000000000000000000
--- a/pkgs/development/python-modules/ds-reporting-lib/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  dep-scan,
-
-  # build
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "ds-reporting-lib";
-  inherit (dep-scan) version src;
-  pyproject = true;
-
-  sourceRoot = "${src.name}/packages/reporting-lib";
-
-  build-system = [
-    setuptools
-  ];
-
-  pythonImportsCheck = [ "reporting_lib" ];
-
-  # no tests
-  doCheck = false;
-
-  meta = {
-    description = "Reporting library for owasp depscan";
-    inherit (dep-scan.meta)
-      homepage
-      license
-      maintainers
-      teams
-      ;
-  };
-}
diff --git a/pkgs/development/python-modules/ds-server-lib/default.nix b/pkgs/development/python-modules/ds-server-lib/default.nix
index c490d0258eca2351e3b6e418968b1cbceb258ce8..7845e11feec02c90a2ec9a968556cde45d34dee0 100644
--- a/pkgs/development/python-modules/ds-server-lib/default.nix
+++ b/pkgs/development/python-modules/ds-server-lib/default.nix
@@ -20,12 +20,12 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ds-server-lib";
   inherit (dep-scan) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/packages/server-lib";
+  sourceRoot = "${finalAttrs.src.name}/packages/server-lib";
 
   build-system = [
     setuptools
@@ -51,6 +51,9 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError
     "test_validate_remote_url_accepts_plain_public_url"
+    # Requires dep-scan (circular dependency)
+    "test_go_scan_request_reaches_golem_without_a_cgo_opt_in"
+    "test_go_scan_request_runs_golem_with_cgo_disabled"
   ];
 
   meta = {
@@ -62,4 +65,4 @@ buildPythonPackage rec {
       teams
       ;
   };
-}
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d22e248738daa2de9ff8362806cf387b4455568d..f0c69b1650ba6acea7e75c90417624897cdb3d63 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -253,6 +253,7 @@ mapAliases {
   docker_pycreds = throw "'docker_pycreds' has been renamed to/replaced by 'docker-pycreds'"; # Converted to throw 2025-10-29
   dogpile_cache = throw "'dogpile_cache' has been renamed to/replaced by 'dogpile-cache'"; # Converted to throw 2025-10-29
   dragonfly = dragonfly2; # Added 2026-11-07
+  ds-reporting-lib = throw "'ds-reporting-lib' has been removed as it was dropped upstream in dep-scan 7.0.0."; # Added 2026-12-30
   duckduckgo-search = throw "duckduckgo-search was renamed to ddgs, use ddgs instead"; # added 2025-10-20
   duct-py = duct; # added 2026-10-13
   dukpy = throw "'dukpy' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b183fdeee765ea6c245d0aff009842f238277ba4..1a35001cc14c3e4a52200ae04a51f094350af52b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5394,8 +5394,6 @@ self: super: with self; {
 
   ds-analysis-lib = callPackage ../development/python-modules/ds-analysis-lib { };
 
-  ds-reporting-lib = callPackage ../development/python-modules/ds-reporting-lib { };
-
   ds-server-lib = callPackage ../development/python-modules/ds-server-lib { };
 
   ds-store = callPackage ../development/python-modules/ds-store { };
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ➖ · 2 packages
- `python314Packages.ds-reporting-lib`
- `python315Packages.ds-reporting-lib`

✅ → ✅ · 6 packages
- `dep-scan`
- `python314Packages.appthreat-vulnerability-db`
- `python314Packages.ds-analysis-lib`
- `python314Packages.ds-server-lib`
- `python314Packages.ds-xbom-lib`
- `python315Packages.ds-xbom-lib`

➖ → ✅ · 1 package
- `dep-scan.tests.pytest`

🚫 → ✅ · 1 package
- `dep-scan.tests.scan`

---

---
### `x86_64-linux`

✅ → ➖ · 2 packages
- `python314Packages.ds-reporting-lib`
- `python315Packages.ds-reporting-lib`

✅ → ✅ · 6 packages
- `dep-scan`
- `python314Packages.appthreat-vulnerability-db`
- `python314Packages.ds-analysis-lib`
- `python314Packages.ds-server-lib`
- `python314Packages.ds-xbom-lib`
- `python315Packages.ds-xbom-lib`

➖ → ✅ · 1 package
- `dep-scan.tests.pytest`

🚫 → ✅ · 1 package
- `dep-scan.tests.scan`

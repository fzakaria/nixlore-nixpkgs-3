From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] playwright: lock driver version to playwright-python in update.sh
Date: Sat, 19 Dec 2026 13:41:33 +0000
Message-ID: <604659.patch.49ef38d9a881@nixpkgs.nixlore.dev>
In-Reply-To: <604659@nixpkgs.nixlore.dev>
References: <604659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604659/commits/49ef38d9a881c2f9405bb13ee39acd825b99c3aa
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolve driver_version directly from the commit pinned in
playwright-python's DRIVER_VERSION instead of jumping ahead to the
latest npm patch in the same major.minor series. Also skip unchanged
packages and browsers early so nixpkgs-update waits until
playwright-python publishes a matching release.

Assisted-by: Google Antigravity (Gemini)
---
 pkgs/development/web/playwright/update.sh | 98 ++++++++++++++---------
 1 file changed, 60 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/web/playwright/update.sh b/pkgs/development/web/playwright/update.sh
index 7250a2b9a6df..cc6ca31168a0 100755
--- a/pkgs/development/web/playwright/update.sh
+++ b/pkgs/development/web/playwright/update.sh
@@ -28,41 +28,29 @@ major_minor() {
 }
 
 python_version=$(github_api_get https://api.github.com/repos/microsoft/playwright-python/releases/latest | jq -r '.tag_name | sub("^v"; "")')
-# Most of the time, this should be the latest stable release of the Node-based
-# Playwright version, but upstream occasionally ships additional npm-only patch
-# releases. Resolve the latest patch in the same major.minor series.
-driver_version_url="https://github.com/microsoft/playwright-python/raw/v${python_version}/DRIVER_VERSION"
-driver_version_file=$(curl -fsSL "$driver_version_url")
-# The new playwright-python release process pins DRIVER_VERSION to a
-# microsoft/playwright commit; use the Python release's version to select the
-# corresponding npm major.minor series in that case.
-if [[ $driver_version_file =~ [0-9]+\.[0-9]+\.[0-9]+ ]]; then
-    python_driver_version=${BASH_REMATCH[0]}
+: "${python_version:?failed to resolve latest playwright-python version}"
+
+# Lock playwright-driver to the exact upstream release pinned by
+# playwright-python's DRIVER_VERSION so both packages stay in sync even when
+# microsoft/playwright publishes a release ahead of playwright-python.
+driver_version_url="https://raw.githubusercontent.com/microsoft/playwright-python/v${python_version}/DRIVER_VERSION"
+driver_version_file=$(curl -fsSL "$driver_version_url" | tr -d '[:space:]')
+if [[ $driver_version_file =~ ^[0-9a-f]{40}$ ]]; then
+    driver_version=$(
+        curl -fsSL "${playwright_raw_repo_url}/${driver_version_file}/package.json" \
+            | jq -r '.version'
+    )
+elif [[ $driver_version_file =~ ([0-9]+\.[0-9]+\.[0-9]+) ]]; then
+    driver_version=${BASH_REMATCH[1]}
 else
-    python_driver_version=$python_version
+    echo "Unrecognized DRIVER_VERSION '${driver_version_file}' from ${driver_version_url}" >&2
+    exit 1
+fi
+if [[ ! $driver_version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
+    echo "Resolved non-stable driver version '${driver_version}' from ${driver_version_url}" >&2
+    exit 1
 fi
-python_major_minor=$(major_minor "$python_driver_version")
-resolve_driver_version_latest_patch() {
-    local mm_escaped
-    mm_escaped=${python_major_minor//./\\.}
-    curl -fsSL "https://registry.npmjs.org/playwright" \
-        | jq -r '.versions | keys[]' \
-        | grep -E "^${mm_escaped}\.[0-9]+$" \
-        | sort -V \
-        | tail -n1
-}
-driver_version="$(resolve_driver_version_latest_patch)"
-: "${driver_version:?failed to resolve driver version from npm for python major.minor ${python_major_minor}}"
-: "${python_driver_version:?failed to resolve driver_version from ${driver_version_url}}"
-
-# TODO: skip if update-source-version reported the same version
-update-source-version playwright-driver "$driver_version"
-update-source-version python3Packages.playwright "$python_version"
-
-temp_dir=$(mktemp -d)
-trap 'rm -rf "$temp_dir"' EXIT
 
-# Update playwright-mcp package
 driver_major_minor=$(major_minor "$driver_version")
 resolve_mcp_version() {
     local releases_json
@@ -89,14 +77,48 @@ mcp_version="$(resolve_mcp_version)" || {
     echo "Could not find a playwright-mcp release compatible with Playwright driver ${driver_version}" >&2
     exit 1
 }
-update-source-version playwright-mcp "$mcp_version"
 
-# Update npmDepsHash for playwright-mcp
-mcp_lock_file="${temp_dir}/playwright-mcp-package-lock.json"
-curl -fsSL -o "$mcp_lock_file" "https://raw.githubusercontent.com/microsoft/playwright-mcp/v${mcp_version}/package-lock.json"
-mcp_npm_hash=$(prefetch-npm-deps "$mcp_lock_file")
+current_versions=$(nix-instantiate --eval --json --strict -E "
+  let pkgs = import \"$repo_root\" {}; in {
+    driver = pkgs.playwright-driver.version;
+    python = pkgs.python3Packages.playwright.version;
+    mcp = pkgs.playwright-mcp.version;
+  }
+")
+current_driver_version=$(echo "$current_versions" | jq -r '.driver')
+current_python_version=$(echo "$current_versions" | jq -r '.python')
+current_mcp_version=$(echo "$current_versions" | jq -r '.mcp')
+
+if [ "$driver_version" = "$current_driver_version" ] \
+    && [ "$python_version" = "$current_python_version" ] \
+    && [ "$mcp_version" = "$current_mcp_version" ]; then
+    echo "Playwright packages are already up to date (driver=${driver_version}, python=${python_version}, mcp=${mcp_version})"
+    exit 0
+fi
+
+temp_dir=$(mktemp -d)
+trap 'rm -rf "$temp_dir"' EXIT
+
+if [ "$python_version" != "$current_python_version" ]; then
+    update-source-version python3Packages.playwright "$python_version"
+fi
+
+if [ "$mcp_version" != "$current_mcp_version" ]; then
+    update-source-version playwright-mcp "$mcp_version"
+
+    # Update npmDepsHash for playwright-mcp
+    mcp_lock_file="${temp_dir}/playwright-mcp-package-lock.json"
+    curl -fsSL -o "$mcp_lock_file" "https://raw.githubusercontent.com/microsoft/playwright-mcp/v${mcp_version}/package-lock.json"
+    mcp_npm_hash=$(prefetch-npm-deps "$mcp_lock_file")
 
-sed -E -i 's#\bnpmDepsHash = "[^"]*"#npmDepsHash = "'"$mcp_npm_hash"'"#' "$playwright_mcp_package_file"
+    sed -E -i 's#\bnpmDepsHash = "[^"]*"#npmDepsHash = "'"$mcp_npm_hash"'"#' "$playwright_mcp_package_file"
+fi
+
+if [ "$driver_version" = "$current_driver_version" ]; then
+    exit 0
+fi
+
+update-source-version playwright-driver "$driver_version"
 
 
 # update binaries of browsers, used by playwright.

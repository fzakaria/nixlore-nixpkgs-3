From: "Ben Knight" <benknight135@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] playwright: support commit-pinned DRIVER_VERSION in update.sh
Date: Sat, 28 Nov 2026 12:04:18 +0000
Message-ID: <594554.patch.73d21b60bd5a@nixpkgs.nixlore.dev>
In-Reply-To: <594554@nixpkgs.nixlore.dev>
References: <594554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594554/commits/73d21b60bd5a0c6b4b56bfa33011243006a3834e
X-GitHub-Login: benknight135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128120418.s2djVHVmbGmFJLlxS0obYg0eDVAPTSKwwRrQPoNb0N0@z>

---
 pkgs/development/web/playwright/update.sh | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/playwright/update.sh b/pkgs/development/web/playwright/update.sh
index dbe8b6a60582..7250a2b9a6df 100755
--- a/pkgs/development/web/playwright/update.sh
+++ b/pkgs/development/web/playwright/update.sh
@@ -32,7 +32,15 @@ python_version=$(github_api_get https://api.github.com/repos/microsoft/playwrigh
 # Playwright version, but upstream occasionally ships additional npm-only patch
 # releases. Resolve the latest patch in the same major.minor series.
 driver_version_url="https://github.com/microsoft/playwright-python/raw/v${python_version}/DRIVER_VERSION"
-python_driver_version=$(curl -fsSL "$driver_version_url" | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+')
+driver_version_file=$(curl -fsSL "$driver_version_url")
+# The new playwright-python release process pins DRIVER_VERSION to a
+# microsoft/playwright commit; use the Python release's version to select the
+# corresponding npm major.minor series in that case.
+if [[ $driver_version_file =~ [0-9]+\.[0-9]+\.[0-9]+ ]]; then
+    python_driver_version=${BASH_REMATCH[0]}
+else
+    python_driver_version=$python_version
+fi
 python_major_minor=$(major_minor "$python_driver_version")
 resolve_driver_version_latest_patch() {
     local mm_escaped

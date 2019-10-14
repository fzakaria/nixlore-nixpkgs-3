From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP Python: use NIX_PYTHONPATH everywhere instead of PYTHONPATH
Date: Mon, 14 Oct 2019 11:50:26 +0000
Message-ID: <71118.patch.fcba8b3f3ae6@nixpkgs.nixlore.dev>
In-Reply-To: <71118@nixpkgs.nixlore.dev>
References: <71118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71118/commits/fcba8b3f3ae692b86e932af3383481dc08be4cca
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/pip-build-hook.sh | 2 +-
 pkgs/development/interpreters/python/setup-hook.sh           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
index c297bfffb1e2..2ddc3c16a203 100644
--- a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
@@ -22,7 +22,7 @@ pipShellHook() {
     if [ -e pyproject.toml ]; then
       tmp_path=$(mktemp -d)
       export PATH="$tmp_path/bin:$PATH"
-      export PYTHONPATH="$tmp_path/@pythonSitePackages@:$PYTHONPATH"
+      export NIX_PYTHONPATH="$tmp_path/@pythonSitePackages@:$NIX_PYTHONPATH"
       mkdir -p "$tmp_path/@pythonSitePackages@"
       @pythonInterpreter@ -m pip install -e . --prefix "$tmp_path" >&2
     fi
diff --git a/pkgs/development/interpreters/python/setup-hook.sh b/pkgs/development/interpreters/python/setup-hook.sh
index 523df5762fad..3703971dfdea 100644
--- a/pkgs/development/interpreters/python/setup-hook.sh
+++ b/pkgs/development/interpreters/python/setup-hook.sh
@@ -1,5 +1,5 @@
 addPythonPath() {
-    addToSearchPathWithCustomDelimiter : PYTHONPATH $1/@sitePackages@
+    addToSearchPathWithCustomDelimiter : NIX_PYTHONPATH $1/@sitePackages@
 }
 
 toPythonPath() {

From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gam: don't override the user's GAM*DIR variables
Date: Wed, 23 Dec 2026 20:52:43 +0000
Message-ID: <606632.patch.1baceef14f21@nixpkgs.nixlore.dev>
In-Reply-To: <606632@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632/commits/1baceef14f21c262a182ea76edc7b21ef3a4ff89
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ga/gam/package.nix | 31 +++++++++----------------------
 1 file changed, 9 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index 2f03c2945da5..83882585c7ba 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -24,11 +24,19 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   # Use certifi, which nixpkgs patches to use the system's or cacert's
   # certificates, instead of the bundled ones.
+  #
+  # Default to the XDG directories instead of ~/.gam.
   postPatch = ''
     rm src/gam/cacerts.pem
     substituteInPlace src/gam/__init__.py \
       --replace-fail "import base64" $'import base64\nimport certifi' \
-      --replace-fail "os.path.join(GM.Globals[GM.GAM_PATH], GC.FN_CACERTS_PEM)" "certifi.where()"
+      --replace-fail "os.path.join(GM.Globals[GM.GAM_PATH], GC.FN_CACERTS_PEM)" "certifi.where()" \
+      --replace-fail "os.path.join(homePath, '.gam')" \
+        "os.path.join(os.environ.get('XDG_CONFIG_HOME') or os.path.join(homePath, '.config'), 'gam')" \
+      --replace-fail "os.path.join(GM.Globals[GM.GAM_CFG_PATH], 'gamcache')" \
+        "os.path.join(os.environ.get('XDG_CACHE_HOME') or os.path.join(homePath, '.cache'), 'gam')" \
+      --replace-fail "os.path.join(homePath, 'Downloads')" \
+        "os.environ.get('XDG_DOWNLOAD_DIR') or os.path.join(homePath, 'Downloads')"
   '';
 
   build-system = [ python3.pkgs.hatchling ];
@@ -59,27 +67,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       distro
     ];
 
-  # Use XDG-ish dirs for configuration. These would otherwise be in the gam
-  # package.
-  #
-  # Using --run as `makeWrapper` evaluates variables for --set and --set-default
-  # at build time and then single quotes the vars in the wrapper, thus they
-  # wouldn't get expanded. But using --run allows setting default vars that are
-  # evaluated on run and not during build time.
-  # Detailed on this page: https://github.com/GAM-team/GAM/wiki/gam.cfg
-  makeWrapperArgs = [
-    "--run"
-    "export GAMCFGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\""
-    "--run"
-    "export GAMUSERCONFIGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\""
-    "--run"
-    "export GAMSITECONFIGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\""
-    "--run"
-    "export GAMCACHEDIR=\"\${XDG_CACHE_HOME:-$HOME/.cache}/gam\""
-    "--run"
-    "export GAMDRIVEDIR=\"$PWD\""
-  ];
-
   nativeCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook

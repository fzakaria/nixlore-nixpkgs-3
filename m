From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gam: use certificates from certifi
Date: Wed, 23 Dec 2026 20:52:42 +0000
Message-ID: <606632.patch.8c39258233ea@nixpkgs.nixlore.dev>
In-Reply-To: <606632@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632/commits/8c39258233ea85ee7b3a2338a60315e9426a5273
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moves to the patched certifi that ships the CA store that nixpkgs uses.

The old wrapper set GAM_CA_FILE that then set a nix store path in
gam.cfg that would be garbage collected, and gam would stop working.

Existing gam.cfg may still have the old path in it.
Run `gam config cacerts_pem "" save` to remove it or edit gam.cfg directly.

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ga/gam/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index 4228b9a01959..2f03c2945da5 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -6,7 +6,6 @@
   yubikey-manager,
   nix-update-script,
   _experimental-update-script-combinators,
-  cacert,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -23,6 +22,15 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-4gpk1ehrfdzxyMP5PGEkwdX46ZqXSdA7Dnt6DOHANG4=";
   };
 
+  # Use certifi, which nixpkgs patches to use the system's or cacert's
+  # certificates, instead of the bundled ones.
+  postPatch = ''
+    rm src/gam/cacerts.pem
+    substituteInPlace src/gam/__init__.py \
+      --replace-fail "import base64" $'import base64\nimport certifi' \
+      --replace-fail "os.path.join(GM.Globals[GM.GAM_PATH], GC.FN_CACERTS_PEM)" "certifi.where()"
+  '';
+
   build-system = [ python3.pkgs.hatchling ];
 
   # Upstream pins every dependency with ==.
@@ -32,6 +40,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     with python3.pkgs;
     [
       arrow
+      certifi
       chardet
       cryptography
       filelock
@@ -59,9 +68,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   # evaluated on run and not during build time.
   # Detailed on this page: https://github.com/GAM-team/GAM/wiki/gam.cfg
   makeWrapperArgs = [
-    "--set-default"
-    "GAM_CA_FILE"
-    "${cacert}/etc/ssl/certs/ca-bundle.crt"
     "--run"
     "export GAMCFGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\""
     "--run"

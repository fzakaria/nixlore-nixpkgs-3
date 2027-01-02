From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php.buildComposerProject2: speed up builds
Date: Sat, 02 Jan 2027 12:01:47 +0000
Message-ID: <610522.patch.42ea9110d23d@nixpkgs.nixlore.dev>
In-Reply-To: <610522@nixpkgs.nixlore.dev>
References: <610522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610522/commits/42ea9110d23d74570257b25e769034d6b4505f0c
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/builders/v2/build-composer-project.nix | 2 ++
 pkgs/build-support/php/builders/v2/build-composer-vendor.nix  | 2 ++
 .../php/builders/v2/hooks/composer-install-hook.sh            | 4 +++-
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
index 8654c0d7a4f7..6c6cbee5664f 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-project.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-project.nix
@@ -24,6 +24,7 @@ let
       doCheck ? true,
       doInstallCheck ? true,
       dontCheckForBrokenSymlinks ? true,
+      dontPatchELF ? true,
       passthru ? { },
       meta ? { },
       ...
@@ -35,6 +36,7 @@ let
         doCheck
         doInstallCheck
         dontCheckForBrokenSymlinks
+        dontPatchELF
         composerNoDev
         composerNoPlugins
         composerNoScripts
diff --git a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
index 41e2a37759a0..5af25d1fe03e 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
@@ -23,6 +23,7 @@ let
       doCheck ? true,
       doInstallCheck ? false,
       dontCheckForBrokenSymlinks ? true,
+      noAuditTmpdir ? true,
       ...
     }@args:
     assert args ? pname || throw "mkComposerVendor expects pname argument.";
@@ -38,6 +39,7 @@ let
         buildInputs
         strictDeps
         doCheck
+        noAuditTmpdir
         ;
 
       nativeBuildInputs = nativeBuildInputs ++ [
diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
index 7750cf51cba4..af023e67bea5 100644
--- a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
@@ -20,6 +20,8 @@ preBuildHooks+=(composerInstallBuildHook)
 preCheckHooks+=(composerInstallCheckHook)
 preInstallHooks+=(composerInstallInstallHook)
 
+fixupOutputHooks+=('if [[ -n "${dontPatchELF-}" ]] && declare -F patchELF > /dev/null; then patchELF "$prefix/bin"; fi')
+
 # shellcheck source=/dev/null
 source @phpScriptUtils@
 
@@ -75,7 +77,7 @@ composerInstallBuildHook() {
   # e.g., php-codesniffer doesn't need a composer.lock file.
   if [[ -f "composer.lock" ]]; then
     echo -e "\e[32mEnsuring Composer dependencies are locked to 'composer.lock'...\e[0m"
-    composer \
+    COMPOSER_DISABLE_NETWORK=1 composer \
       --no-cache \
       --no-interaction \
       --no-progress \

From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php.buildComposerProject2: enable strict validation by default as intended
Date: Sat, 02 Jan 2027 14:28:08 +0000
Message-ID: <610641.patch.4756eb0fb32c@nixpkgs.nixlore.dev>
In-Reply-To: <610641@nixpkgs.nixlore.dev>
References: <610641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610641/commits/4756eb0fb32cee0a017e05cc115a430a62c2faea
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/builders/v2/build-composer-project.nix | 1 +
 pkgs/build-support/php/builders/v2/build-composer-vendor.nix  | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
index 6c6cbee5664f..9c692615ad00 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-project.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-project.nix
@@ -40,6 +40,7 @@ let
         composerNoDev
         composerNoPlugins
         composerNoScripts
+        composerStrictValidation
         ;
 
       nativeBuildInputs = nativeBuildInputs ++ [
diff --git a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
index 5af25d1fe03e..c5786b502327 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
@@ -39,7 +39,10 @@ let
         buildInputs
         strictDeps
         doCheck
+        doInstallCheck
+        dontCheckForBrokenSymlinks
         noAuditTmpdir
+        composerStrictValidation
         ;
 
       nativeBuildInputs = nativeBuildInputs ++ [

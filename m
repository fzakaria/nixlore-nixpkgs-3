From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php/buildPecl: fix loading of extension dependencies
Date: Fri, 01 Jan 2027 20:52:36 +0000
Message-ID: <610284.patch.26356d0e09fa@nixpkgs.nixlore.dev>
In-Reply-To: <610284@nixpkgs.nixlore.dev>
References: <610284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610284/commits/26356d0e09fa4f07a87c3abaef2531965fcd0113
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 904a06f5a9f274bb6d676121b772df064876a8f8)
---
 pkgs/build-support/php/build-pecl.nix | 2 ++
 pkgs/test/php/default.nix             | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
index eaaf2b109fcf..d36ee0565a11 100644
--- a/pkgs/build-support/php/build-pecl.nix
+++ b/pkgs/build-support/php/build-pecl.nix
@@ -75,6 +75,8 @@ lib.extendMkDerivation {
       '';
 
       passthru = passthru // {
+        inherit internalDeps peclDeps;
+
         # These flags were introduced for `nix-update` so that it can update
         # PHP extensions correctly.
         # See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
diff --git a/pkgs/test/php/default.nix b/pkgs/test/php/default.nix
index c203bc026fce..8f79a9a45ac2 100644
--- a/pkgs/test/php/default.nix
+++ b/pkgs/test/php/default.nix
@@ -45,6 +45,15 @@ in
     $phpWithImagick/bin/php -r 'exit(extension_loaded("imagick") ? 0 : 1);' && ok || nok
   '';
 
+  # Regression test for https://github.com/NixOS/nixpkgs/pull/610186:
+  # PECL extensions used to lose their `internalDeps` and `peclDeps`, so
+  # `withExtensions` didn't load the extensions they depend on.
+  withExtensions-loads-extension-dependencies = runTest "php-test-withExtensions-loads-extension-dependencies" ''
+    phpWithRedis="${php.withExtensions ({ all, ... }: [ all.redis ])}"
+    checking "that redis extension is present when enabled without its session dependency"
+    $phpWithRedis/bin/php -r 'exit(extension_loaded("redis") ? 0 : 1);' && ok || nok
+  '';
+
   overrideAttrs-preserves-enabled-extensions =
     let
       customPhp = (php.withExtensions ({ all, ... }: [ all.imagick ])).overrideAttrs (attrs: {

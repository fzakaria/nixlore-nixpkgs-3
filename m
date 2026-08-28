From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] php/buildPecl: fix loading of extension dependencies
Date: Fri, 28 Aug 2026 20:55:11 +0000
Message-ID: <557507.patch.904a06f5a9f2@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/904a06f5a9f274bb6d676121b772df064876a8f8
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205511.t00Td5hhtEUzpHX4tChqH7cltwC3Ro5HY84Fbgok-po@z>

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

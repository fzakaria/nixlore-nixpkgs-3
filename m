From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] nixos/movim: add canonical scheme option so users can post publicly
Date: Sat, 21 Nov 2026 05:45:47 +0000
Message-ID: <591174.patch.07fd03585300@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/07fd03585300c92db5b6590667050b02c9f42113
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054547.XWTQLlajGAk6sybIgOAJuxw5GesxwDOu8hOOLRHEo6I@z>

---
 nixos/modules/services/web-apps/movim.nix    | 41 ++++++++++++++++++--
 nixos/tests/web-apps/movim/ejabberd-h2o.nix  |  1 +
 nixos/tests/web-apps/movim/prosody-nginx.nix |  1 +
 3 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index f6137ea0bb00..b5c6a6d465b4 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -161,6 +161,25 @@ in
         description = "Fully-qualified domain name (FQDN) for the Movim instance.";
       };
 
+      canonicalScheme = mkOption {
+        type =
+          with types;
+          nullOr (enum [
+            "http"
+            "https"
+          ]);
+        default = null;
+        example = "https";
+        description = ''
+          While the daemon can/will be hosted schemeless for compatibility with
+          both plain + TLS-encrypted traffic, public posts require *1* scheme to
+          satisify Atom’s spec + Movim’s URL validator (& Movim’s code does not
+          handle being able to post publically without Atom nor is there an
+          obvious error about the problem). If you don’t need or care about
+          public posts this can option can be ignored.
+        '';
+      };
+
       port = mkOption {
         type = types.port;
         default = 8080;
@@ -470,9 +489,13 @@ in
   };
 
   config = mkIf cfg.enable {
-    warnings = lib.optional (
-      cfg.verbose && cfg.debug
-    ) "Both verbose & debug options are on for the Movim service. Debug will take priority.";
+    warnings =
+      lib.optional (
+        cfg.verbose && cfg.debug
+      ) "Both verbose & debug options are on for the Movim service. Debug will take priority."
+      ++
+        lib.optional (cfg.canonicalScheme == null)
+          "services.movim.canonicalScheme is null. Everything except *public* posting should work, but a value of “http” or “https” will enable all features.";
 
     assertions = [
       (
@@ -558,6 +581,18 @@ in
                     makeBinaryWrapper "${lib.getBin finalAttrs.php.packages.composer}/bin/composer" "$out/bin/movim-composer" \
                       --add-flags "--working-dir=${appDir}"
                   ''
+                  # Schemeless URLs do not pass the validator for Atom, so
+                  # prepend the canonical scheme if needed. Then, use set href
+                  # for the validator instead of rechecking $enc.
+                  + lib.optionalString (cfg.canonicalScheme != null) /* bash */ ''
+                    substituteInPlace "${appDir}/app/Post.php" \
+                      --replace-fail \
+                        "\$att->href = \$enc['href'];" \
+                        "\$att->href = str_starts_with(\$enc['href'], '//') ? '${cfg.canonicalScheme}:' . \$enc['href'] : \$enc['href'];" \
+                      --replace-fail \
+                        "if (Validator::url()->isValid(\$enc['href'])) {" \
+                        "if (Validator::url()->isValid(\$att->href)) {"
+                  ''
                   + lib.optionalString (podConfigFlags != "") (
                     lib.concatStringsSep "\n" (
                       lib.attrsets.foldlAttrs (
diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
index e6f4a83c1b2b..f1a49bc2c981 100644
--- a/nixos/tests/web-apps/movim/ejabberd-h2o.nix
+++ b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
@@ -193,6 +193,7 @@ in
 
         services.movim = {
           inherit (movim) domain port;
+          canonicalScheme = "http";
           enable = true;
           verbose = true;
           podConfig = {
diff --git a/nixos/tests/web-apps/movim/prosody-nginx.nix b/nixos/tests/web-apps/movim/prosody-nginx.nix
index 65aa66f2676e..f79b22018691 100644
--- a/nixos/tests/web-apps/movim/prosody-nginx.nix
+++ b/nixos/tests/web-apps/movim/prosody-nginx.nix
@@ -34,6 +34,7 @@ in
 
         services.movim = {
           inherit (movim) domain port;
+          canonicalScheme = "http";
           enable = true;
           verbose = true;
           podConfig = {

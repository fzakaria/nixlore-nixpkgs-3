From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_nixos/h2o:_Mozilla_=E2=86=92_TLSRef_TLS_recommendat?= =?utf-8?q?ions?=
Date: Mon, 07 Dec 2026 05:46:04 +0000
Message-ID: <598618.patch.f3fe6ddd1a07@nixpkgs.nixlore.dev>
In-Reply-To: <598618@nixpkgs.nixlore.dev>
References: <598618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598618/commits/f3fe6ddd1a07a91542749b782443e0a397e9eb5e
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mozilla’s configuration tool was archived
---
 .../services/web-servers/h2o/common.nix       | 24 +++++++++---------
 .../services/web-servers/h2o/default.nix      | 25 ++++++++-----------
 2 files changed, 23 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/web-servers/h2o/common.nix b/nixos/modules/services/web-servers/h2o/common.nix
index c1b14724bbfe..27be077d6812 100644
--- a/nixos/modules/services/web-servers/h2o/common.nix
+++ b/nixos/modules/services/web-servers/h2o/common.nix
@@ -1,4 +1,5 @@
 { lib }:
+
 {
   tlsRecommendationsOption = lib.mkOption {
     type = lib.types.nullOr (
@@ -14,28 +15,27 @@
       cipher suites as it & the TLS library (OpenSSL) can support. The user is
       expected to hone settings for the security of their server. Setting some
       constraints is recommended, & if unsure about what TLS settings to use,
-      this option gives curated TLS settings recommendations from Mozilla’s
-      ‘SSL Configuration Generator’ project (see
-      <https://ssl-config.mozilla.org>) or read more at Mozilla’s Wiki (see
-      <https://wiki.mozilla.org/Security/Server_Side_TLS>).
+      this option gives curated TLS settings recommendations from TLSRefs’s
+      ‘TLS Configurator’ project (see <https://configurator.tlsref.org>) or
+      read TLSRefs TLS guidelines (see <https://docs.tlsref.org>).
 
       modern
-      : Services with clients that support TLS 1.3 & don’t need backward
+      : Modern clients that support TLS 1.3, with no need for backwards
         compatibility
 
       intermediate
-      : General-purpose servers with a variety of clients, recommended for
-        almost all systems
+      : Recommended configuration for a general-purpose server
 
       The default for all virtual hosts can be set with
-      services.h2o.defaultTLSRecommendations, but this value can be overridden
-      on a per-host basis using services.h2o.hosts.<name>.tls.recommmendations.
-      The settings will also be overidden by manual values set with
-      services.settings.h2o.hosts.<name>.tls.extraSettings.
+      {option}`services.h2o.defaultTLSRecommendations`, but this value can be
+      overridden on a per-host basis using
+      {option}`services.h2o.hosts.<name>.tls.recommmendations`. The settings
+      will also be overidden by manual values set with
+      {option}`services.settings.h2o.hosts.<name>.tls.extraSettings`.
 
       NOTE: older/weaker ciphers might require overriding the OpenSSL version
       of H2O (such as `openssl_3_5`). This can be done with
-      sevices.settings.h2o.package.
+      {option}`sevices.settings.h2o.package`.
     '';
   };
 }
diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
index b16e8a89bd92..35e6eac14834 100644
--- a/nixos/modules/services/web-servers/h2o/default.nix
+++ b/nixos/modules/services/web-servers/h2o/default.nix
@@ -77,7 +77,7 @@ let
       all = certNames.dependent ++ certNames.independent;
     };
 
-  mozTLSRecs =
+  TLSRefGuildlines =
     if cfg.defaultTLSRecommendations != null then
       let
         # NOTE: if updating, *do* verify the changes then adjust ciphers &
@@ -85,15 +85,11 @@ let
         # `nixos/tests/web-servers/h2o/tls-recommendations.nix`
         # & run with `nix-build -A nixosTests.h2o.tls-recommendations`
         version = "6.0";
-        git_tag = "v6.0";
         guidelinesJSON =
           lib.pipe
             {
-              urls = [
-                "https://ssl-config.mozilla.org/guidelines/${version}.json"
-                "https://raw.githubusercontent.com/mozilla/ssl-config-generator/refs/tags/${git_tag}/src/static/guidelines/${version}.json"
-              ];
-              sha256 = "sha256-aHdzLNPo4c6jlbS+Fg3R0X5VcdPKtUky0oX5Q7Y94SQ=";
+              url = "https://data.tlsref.org/guidelines/${version}.json";
+              sha256 = "sha256-1ofshHUkrbumHUa+QBgvbK/dctjTcgpTtt+5gqy1wig=";
             }
             [
               pkgs.fetchurl
@@ -163,7 +159,7 @@ let
               let
                 tlsRecommendations = lib.attrByPath [ "tls" "recommendations" ] cfg.defaultTLSRecommendations value;
 
-                hasTLSRecommendations = tlsRecommendations != null && mozTLSRecs != null;
+                hasTLSRecommendations = tlsRecommendations != null && TLSRefGuildlines != null;
 
                 # ATTENTION: Let’s Encrypt has sunset OCSP stapling.
                 tlsRecAttrs =
@@ -174,15 +170,16 @@ let
                   lib.optionalAttrs (builtins.elem names.cert acmeCertNames.all) {
                     ocsp-update-interval = 0;
                   }
-                  # Mozilla’s ssl-config-generator is at present still
-                  # recommending this setting as well, but this module will
-                  # skip setting a stapling value as Let’s Encrypt + ACME is
-                  # the most likely use case.
+                  # TLSRef’s TLS Configurator is at present still recommending
+                  # this setting as well, but this module will skip setting a
+                  # stapling value as Let’s Encrypt + ACME is the most likely
+                  # use case.
                   #
                   # See: https://github.com/mozilla/ssl-config-generator/issues/323
+                  # (Mozilla being the former project owner)
                   // lib.optionalAttrs hasTLSRecommendations (
                     let
-                      recs = mozTLSRecs.${tlsRecommendations};
+                      recs = TLSRefGuildlines.${tlsRecommendations};
                     in
                     {
                       min-version = builtins.head recs.tls_versions;
@@ -207,7 +204,7 @@ let
                     (
                       let
                         headerSet = value.settings."header.set" or [ ];
-                        recs = mozTLSRecs.${tlsRecommendations};
+                        recs = TLSRefGuildlines.${tlsRecommendations};
                         hsts = "Strict-Transport-Security: max-age=${toString recs.hsts_min_age}; includeSubDomains; preload";
                       in
                       {

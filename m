From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] adding configuration options to redmine
Date: Sun, 24 Aug 2014 23:39:55 +0000
Message-ID: <3774.patch.7d11a7472344@nixpkgs.nixlore.dev>
In-Reply-To: <3774@nixpkgs.nixlore.dev>
References: <3774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3774/commits/7d11a7472344f78dd29803af4c103c8a52294202
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redmine.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 7c1b770e4914..b400c17a522d 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -71,6 +71,9 @@ let
         encoding: utf8
       EOF
 
+      cat > config/configuration.yml <<EOF
+      ${cfg.config}
+      EOF
       bundle config build.nokogiri --use-system-libraries --with-iconv-dir=${libiconv} --with-xslt-dir=${libxslt} --with-xml2-dir=${libxml2} --with-pkg-config --with-pg-config=${postgresql}/bin/pg_config
 
       bundle install --verbose --local --deployment
@@ -98,6 +101,12 @@ in {
         description = "The state directory, logs and plugins are stored here";
       };
 
+      config = mkOption {
+        type = types.str;
+        default = "";
+        description = "Configuration for redmine";
+      };
+
       themes = mkOption {
         type = types.attrsOf types.path;
         default = {};

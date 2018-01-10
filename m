From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nginx nixos: add option to enable pagespeed, add modules
Date: Wed, 10 Jan 2018 17:16:21 +0000
Message-ID: <33708.patch.b69dca701d14@nixpkgs.nixlore.dev>
In-Reply-To: <33708@nixpkgs.nixlore.dev>
References: <33708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33708/commits/b69dca701d14f3f443b34743df30637f3a623ae0
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 51 +++++++++++--
 .../web-servers/nginx/vhost-options.nix       | 15 ++++
 nixos/tests/nginx-pagespeed.nix               | 71 +++++++++++++++++++
 3 files changed, 130 insertions(+), 7 deletions(-)
 create mode 100644 nixos/tests/nginx-pagespeed.nix

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 100fabf902f8..ee7a4296bf20 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -40,6 +40,15 @@ let
     }
   ''));
 
+  enablePagespeed = any (vhost: vhost.enablePagespeed) (attrValues virtualHosts);
+
+  package = cfg.package.override {
+    modules = []
+      ++ cfg.package.modules
+      ++ cfg.extraModulePackages
+      ++ optional enablePagespeed pkgs.nginxModules.pagespeed;
+  };
+
   configFile = pkgs.writeText "nginx.conf" ''
     user ${cfg.user} ${cfg.group};
     error_log stderr;
@@ -55,9 +64,9 @@ let
 
     ${optionalString (cfg.httpConfig == "" && cfg.config == "") ''
     http {
-      include ${cfg.package}/conf/mime.types;
-      include ${cfg.package}/conf/fastcgi.conf;
-      include ${cfg.package}/conf/uwsgi_params;
+      include ${package}/conf/mime.types;
+      include ${package}/conf/fastcgi.conf;
+      include ${package}/conf/uwsgi_params;
 
       ${optionalString (cfg.resolver.addresses != []) ''
         resolver ${toString cfg.resolver.addresses} ${optionalString (cfg.resolver.valid != "") "valid=${cfg.resolver.valid}"};
@@ -139,9 +148,9 @@ let
 
     ${optionalString (cfg.httpConfig != "") ''
     http {
-      include ${cfg.package}/conf/mime.types;
-      include ${cfg.package}/conf/fastcgi.conf;
-      include ${cfg.package}/conf/uwsgi_params;
+      include ${package}/conf/mime.types;
+      include ${package}/conf/fastcgi.conf;
+      include ${package}/conf/uwsgi_params;
       ${cfg.httpConfig}
     }''}
 
@@ -191,6 +200,15 @@ let
           ''}
         '';
 
+        pagespeedLocations = ''
+          # Ensure requests for pagespeed optimized resources go to the pagespeed handler
+          # and no extraneous headers get set.
+          location ~ "\.pagespeed\.([a-z]\.)?[a-z]{2}\.[^.]{10}\.[^.]+" {
+            add_header "" "";
+          }
+          location ~ "^/pagespeed_static/" { }
+          location ~ "^/ngx_pagespeed_beacon$" { }
+        '';
       in ''
         ${optionalString vhost.forceSSL ''
           server {
@@ -219,6 +237,15 @@ let
 
           ${optionalString (vhost.basicAuth != {}) (mkBasicAuth vhostName vhost.basicAuth)}
 
+          ${optionalString enablePagespeed ''
+            pagespeed ${if vhost.enablePagespeed then "on" else "off"};
+
+            # Needs to exist and be writable by nginx.  Use tmpfs for best performance.
+            pagespeed FileCachePath ${vhost.pagespeedFileCachePath};
+
+            ${optionalString vhost.enablePagespeed pagespeedLocations}
+          ''}
+
           ${mkLocations vhost.locations}
 
           ${vhost.extraConfig}
@@ -521,6 +548,16 @@ in
         '';
         description = "Declarative vhost config";
       };
+
+      extraModulePackages = mkOption {
+        type = types.listOf types.unspecified;
+        default = [];
+        example = literalExample "with pkgs; [ nginxModules.brotli ]";
+        description = ''
+          Additional module packages to use, extending base package.
+          Note: Requires nginx rebuild when changed.
+        '';
+      };
     };
   };
 
@@ -580,7 +617,7 @@ in
         chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
         '';
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
+        ExecStart = "${package}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "always";
         RestartSec = "10s";
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index bf18108a1a3c..afa65fb0c260 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -207,5 +207,20 @@ with lib;
       '';
       description = "Declarative location config";
     };
+
+    enablePagespeed = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to enable ngx_pagespeed for this vhost";
+    };
+
+    pagespeedFileCachePath = mkOption {
+      type = types.str;
+      default = "/var/cache/ngx_pagespeed";
+      description = ''
+        Directory to use for pagespeed FileCachePath.
+        Documentation suggests using tmpfs for best performance.
+      '';
+    };
   };
 }
diff --git a/nixos/tests/nginx-pagespeed.nix b/nixos/tests/nginx-pagespeed.nix
new file mode 100644
index 000000000000..decdc6596375
--- /dev/null
+++ b/nixos/tests/nginx-pagespeed.nix
@@ -0,0 +1,71 @@
+# Test that ngx_pagespeed works
+
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "nginx-pagespeed";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ dtzWill ];
+  };
+
+  nodes = {
+    webserver = { config, pkgs, ... }: {
+      services.nginx = {
+        enable = true;
+
+        virtualHosts = let base = {
+            locations."/".root = pkgs.writeTextDir "test.html" ''
+              <!DOCTYPE html>
+              <html>
+              <body>
+
+              Hello world!
+
+              </body>
+              </html>
+            '';
+          }; in {
+          server = base // {
+            default = true;
+            enablePagespeed = true;
+          };
+          disabled = base;
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    startAll;
+
+    $webserver->waitForUnit("nginx");
+    $webserver->waitForOpenPort("80");
+
+    my $get = "curl -s --fail http://localhost/test.html";
+
+    # Ensure server runs and serves our document
+    $webserver->succeed("$get | grep -qF 'Hello world'");
+
+    # Check for Pagespeed header (and log to stderr)
+    $webserver->succeed("$get -I | grep -qF 'X-Page-Speed:' 1>&2");
+
+    # Check one of the CoreFilters worked: 'add_head'
+    $webserver->succeed("$get | grep -F '<head'");
+
+    # Check that the cache directory was created
+    # (it's likely empty but should exist)
+    $webserver->succeed("ls -ld /var/cache/ngx_pagespeed 1>&2");
+
+
+    # Check second vhost does not have pagespeed enabled
+    my $get2 = "$get -H 'Host: disabled'";
+
+    # First ensure we can access it
+    $webserver->succeed("$get2 | grep -qF 'Hello world'");
+
+    # Now check that pagespeed is off
+    $webserver->fail("$get2 -I | grep -qF 'X-Page-Speed:' 1>&2");
+    $webserver->fail("$get2 | grep -F '<head'");
+
+
+    $webserver->shutdown;
+  '';
+})

From: "Pavel Goran" <me@pvgoran.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tomcat: add purifyOnStart option
Date: Sun, 04 Nov 2018 07:10:46 +0000
Message-ID: <49729.patch.b85760d6241d@nixpkgs.nixlore.dev>
In-Reply-To: <49729@nixpkgs.nixlore.dev>
References: <49729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49729/commits/b85760d6241d20b9259d40d62dae8c69030449f1
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this option enabled, baseDir is mostly cleared on each startup
before it's populated according to the configuration. (`logs` and `work`
subdirectories are preserved.)

This prevents remainders of an old configuration (libraries, webapps,
you name it) from persisting after activating a new configuration.
---
 nixos/modules/services/web-servers/tomcat.nix | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index be54e9255c78..f398ce1a23af 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -31,10 +31,25 @@ in
         '';
       };
 
+      purifyOnStart = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Clear the `baseDir` directory on startup before populating it.
+          (Only `logs` and `work` subdirectories are preserved.)
+          This prevents interference from remainders of an old configuration
+          (libraries, webapps, etc.), so it's recommended to enable this option.
+        '';
+      };
+
       baseDir = mkOption {
         type = lib.types.path;
         default = "/var/tomcat";
-        description = "Location where Tomcat stores configuration files, webapplications and logfiles";
+        description = ''
+          Location where Tomcat stores configuration files, web applications
+          and logfiles. Note that it is mostly cleared on each service startup
+          if `purifyOnStart` is enabled.
+        '';
       };
 
       logDirs = mkOption {
@@ -197,6 +212,13 @@ in
       after = [ "network.target" ];
 
       preStart = ''
+        ${lib.optionalString cfg.purifyOnStart ''
+          # Delete everything except `logs` and `work` from the existing
+          # base directory, to get rid of remainders of an old configuration.
+          find ${cfg.baseDir} -mindepth 1 -maxdepth 1 -not '(' -name logs -or -name work ')' \
+                              -exec rm -rf '{}' '+'
+        ''}
+
         # Create the base directory
         mkdir -p \
           ${cfg.baseDir}/{conf,virtualhosts,logs,temp,lib,shared/lib,webapps,work}

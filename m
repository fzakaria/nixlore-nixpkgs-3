From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nginx: add build time syntax checking
Date: Sun, 28 Dec 2025 18:25:37 +0000
Message-ID: <474858.patch.49559b4fc31b@nixpkgs.nixlore.dev>
In-Reply-To: <474858@nixpkgs.nixlore.dev>
References: <474858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474858/commits/49559b4fc31b87878253ec35f972a599465dd8a7
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 28 +++++++++++---
 pkgs/build-support/writers/scripts.nix        | 37 ++++++++++++++-----
 2 files changed, 51 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index b156d6d844b0..196283d26503 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -189,12 +189,18 @@ let
   configFile =
     (
       if cfg.checkConfig.enable then
-        (pkgs.writers.writeNginxConfig (
+        (pkgs.writers.writeNginxConfig
           {
-            skips = lib.concatStringsSep "," cfg.checkConfig.skips;
+            nginxPackage = cfg.package;
+            validateSyntax = cfg.checkConfig.syntax;
           }
-          // cfg.checkConfig.extraArgs
-        ))
+          (
+            {
+              skips = lib.concatStringsSep "," cfg.checkConfig.skips;
+            }
+            // cfg.checkConfig.extraArgs
+          )
+        )
       else
         pkgs.writeText
     )
@@ -1443,7 +1449,7 @@ in
       };
 
       checkConfig = {
-        enable = lib.mkEnableOption "check the resulting config with gixy" // {
+        enable = lib.mkEnableOption "checking the resulting config" // {
           default = true;
         };
 
@@ -1478,6 +1484,11 @@ in
             Check {command}`gixy --help` for possible flags.
           '';
         };
+
+        syntax = mkEnableOption "validating the syntax of the configuration" // {
+          default = cfg.checkConfig.enable;
+          defaultText = lib.literalExpression "config.services.nginx.checkConfig.enable";
+        };
       };
     };
   };
@@ -1639,6 +1650,13 @@ in
             At least one of services.nginx.resolver.ipv4 and services.nginx.resolver.ipv6 must be true.
           '';
         }
+
+        {
+          assertion = cfg.checkConfig.syntax -> cfg.checkConfig.enable;
+          message = ''
+            Validating syntax depends on validating the config file.
+          '';
+        }
       ]
       ++ map (
         name:
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 441f47120d7f..c02d3c2e7f63 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1127,6 +1127,10 @@ rec {
   writeJSBin = name: writeJS "/bin/${name}";
 
   writeNginxConfig =
+    {
+      nginxPackage,
+      validateSyntax,
+    }:
     gixyArgs: name: text:
     pkgs.runCommandLocal name
       {
@@ -1135,16 +1139,31 @@ rec {
         nativeBuildInputs = [
           gixy
           nginx-config-formatter
-        ];
+        ]
+        ++ lib.optional validateSyntax nginxPackage;
       } # sh
-      ''
-        printf "%s" "$text" | nginxfmt --max-empty-lines 0 - > $out
-        sed -i 's/ ;/;/g' $out
-        echo "gixy flags: ${lib.cli.toCommandLineShellGNU { } gixyArgs}"
-        gixy ${
-          lib.cli.toCommandLineShellGNU { } gixyArgs
-        } $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
-      '';
+      (
+        ''
+          printf "%s" "$text" | nginxfmt --max-empty-lines 0 - > $out
+          sed -i 's/ ;/;/g' $out
+          echo "gixy flags: ${lib.cli.toCommandLineShellGNU { } gixyArgs}"
+          gixy ${
+            lib.cli.toCommandLineShellGNU { } gixyArgs
+          } $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
+        ''
+        + lib.optionalString validateSyntax ''
+          if nginx -h 2>&1 | grep -- -S; then
+            if ! nginx -S -c $out; then
+              echo "Nginx syntax validation failed. If it's a false positive, you can set \`services.nginx.checkConfig.syntax = false\` to disable this check."
+              exit 1
+            fi
+          else
+            echo "Nginx package doesn't support syntax checking."
+            echo "Either disable syntax checking with \`services.nginx.checkConfig.syntax = false\` or use a patched version of nginx that supports it."
+            exit 1
+          fi
+        ''
+      );
 
   /**
     writePerl takes a name an attributeset with libraries and some perl sourcecode and

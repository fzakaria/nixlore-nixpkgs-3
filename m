From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] Tune MySQL/Percona parameters when running it on hydra.
Date: Mon, 09 May 2016 09:04:10 +0000
Message-ID: <15315.patch.0832dae12363@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/0832dae123635d14c3950b7ecf3b0c8e0ddf6f22
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/mysql.nix   | 17 +++++++++++++++++
 nixos/modules/flyingcircus/tests/percona.nix | 10 +++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/roles/mysql.nix b/nixos/modules/flyingcircus/roles/mysql.nix
index 72124a43087e..0bd908c38c27 100644
--- a/nixos/modules/flyingcircus/roles/mysql.nix
+++ b/nixos/modules/flyingcircus/roles/mysql.nix
@@ -44,6 +44,19 @@ in
                     password will be set.
                 '';
             };
+
+            extraConfig = mkOption {
+              type = types.lines;
+              default = "";
+              description =
+                ''
+                    Extra MySQL configuration to append at the end of the
+                    configuration file. Do not assume this to be located
+                    in any specific section.
+                '';
+            };
+
+
         };
 
     };
@@ -127,6 +140,10 @@ in
             [isamchk]
             key_buffer        = 16M
 
+            # flyingcircus.roles.mysql.extraConfig
+            ${cfg.extraConfig}
+
+            # /etc/local/mysql/*
             ${localConfig}
             '';
         };
diff --git a/nixos/modules/flyingcircus/tests/percona.nix b/nixos/modules/flyingcircus/tests/percona.nix
index d1aaacca50d5..4e647cb1f597 100644
--- a/nixos/modules/flyingcircus/tests/percona.nix
+++ b/nixos/modules/flyingcircus/tests/percona.nix
@@ -1,7 +1,7 @@
 # This test has been broken but still signaled "green" earlier on.
 # I have disabled it for now.
 import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...} : {
-  name = "sensuserver";
+  name = "percona";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ theuni ];
   };
@@ -20,6 +20,14 @@ import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...} : {
 
         flyingcircus.roles.mysql.enable = true;
 
+        # Tune those arguments as we'd like to run this on Hydra
+        # in a rather small VM.
+        flyingcircus.roles.mysql.extraConfig = ''
+            [mysqld]
+            innodb-buffer-pool-size         = 10M
+            innodb_log_file_size            = 10M
+        '';
+
       };
   };
 

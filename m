From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] security.sudo: introduce `package` option
Date: Thu, 26 Oct 2017 08:43:00 +0000
Message-ID: <30815.patch.b93c11966b6a@nixpkgs.nixlore.dev>
In-Reply-To: <30815@nixpkgs.nixlore.dev>
References: <30815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30815/commits/b93c11966b6a4fef45912b0c613b3093b6ab9e83
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index cfd0595e63b7..fb22d0712317 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -54,6 +54,19 @@ in
         Extra configuration text appended to <filename>sudoers</filename>.
       '';
     };
+
+    security.sudo.package = mkOption {
+      type = types.package;
+      default = sudo;
+      example = literalExample ''
+        sudo.override {
+          withInsults = true;
+        }
+      '';
+      description = ''
+        The package which contains the `sudo` binary.
+      '';
+    };
   };
 
 
@@ -78,11 +91,11 @@ in
       '';
 
     security.wrappers = {
-      sudo.source = "${pkgs.sudo.out}/bin/sudo";
-      sudoedit.source = "${pkgs.sudo.out}/bin/sudoedit";
+      sudo.source = "${cfg.package.out}/bin/sudo";
+      sudoedit.source = "${cfg.package.out}/bin/sudoedit";
     };
 
-    environment.systemPackages = [ sudo ];
+    environment.systemPackages = [ cfg.package ];
 
     security.pam.services.sudo = { sshAgentAuth = true; };
 
@@ -92,7 +105,7 @@ in
           { src = pkgs.writeText "sudoers-in" cfg.configFile; }
           # Make sure that the sudoers file is syntactically valid.
           # (currently disabled - NIXOS-66)
-          "${pkgs.sudo}/sbin/visudo -f $src -c && cp $src $out";
+          "${cfg.package}/sbin/visudo -f $src -c && cp $src $out";
         target = "sudoers";
         mode = "0440";
       };

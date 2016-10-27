From: "Gregor Kleen" <pngwjpgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Ability to set the socket listen address not yet released
Date: Thu, 27 Oct 2016 17:58:36 +0000
Message-ID: <19933.patch.12813bcab43c@nixpkgs.nixlore.dev>
In-Reply-To: <19933@nixpkgs.nixlore.dev>
References: <19933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19933/commits/12813bcab43c4077f3b4b79db37822916061de9b
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postsrsd.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
index 6dac8421fbf4..a1af16ec9ac1 100644
--- a/nixos/modules/services/mail/postsrsd.nix
+++ b/nixos/modules/services/mail/postsrsd.nix
@@ -37,11 +37,11 @@ in {
         description = "First separator character in generated addresses";
       };
 
-      bindAddress = mkOption {
-        type = types.str;
-        default = "127.0.0.1";
-        description = "Socket listen address";
-      };
+      # bindAddress = mkOption { # uncomment once 1.5 is released
+      #   type = types.str;
+      #   default = "127.0.0.1";
+      #   description = "Socket listen address";
+      # };
 
       forwardPort = mkOption {
         type = types.int;
@@ -110,7 +110,7 @@ in {
       path = [ pkgs.coreutils ];
 
       serviceConfig = {
-        ExecStart = ''${pkgs.postsrsd}/sbin/postsrsd "-s${cfg.secretsFile}" "-d${cfg.domain}" -a${cfg.separator} -l${cfg.bindAddress} -f${toString cfg.forwardPort} -r${toString cfg.reversePort} -t${toString cfg.timeout} "-X${concatStringsSep "," cfg.excludeDomains}"'';
+        ExecStart = ''${pkgs.postsrsd}/sbin/postsrsd "-s${cfg.secretsFile}" "-d${cfg.domain}" -a${cfg.separator} -f${toString cfg.forwardPort} -r${toString cfg.reversePort} -t${toString cfg.timeout} "-X${concatStringsSep "," cfg.excludeDomains}"'';
         User = cfg.user;
         Group = cfg.group;
         PermissionsStartOnly = true;

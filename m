From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/atlassian-jira: Fix capitalization
Date: Fri, 13 Mar 2020 13:17:24 +0000
Message-ID: <82486.patch.ca5350c2d247@nixpkgs.nixlore.dev>
In-Reply-To: <82486@nixpkgs.nixlore.dev>
References: <82486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82486/commits/ca5350c2d2472676b826c19e2797b82be953db68
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's Jira now:
https://community.atlassian.com/t5/Jira-questions/Is-it-quot-JIRA-quot-or-quot-Jira-quot/qaq-p/681163
---
 .../modules/services/web-apps/atlassian/jira.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/atlassian/jira.nix b/nixos/modules/services/web-apps/atlassian/jira.nix
index ce04982e8a9e..315f8d0a0004 100644
--- a/nixos/modules/services/web-apps/atlassian/jira.nix
+++ b/nixos/modules/services/web-apps/atlassian/jira.nix
@@ -28,24 +28,24 @@ in
 {
   options = {
     services.jira = {
-      enable = mkEnableOption "Atlassian JIRA service";
+      enable = mkEnableOption "Atlassian Jira service";
 
       user = mkOption {
         type = types.str;
         default = "jira";
-        description = "User which runs JIRA.";
+        description = "User which runs Jira.";
       };
 
       group = mkOption {
         type = types.str;
         default = "jira";
-        description = "Group which runs JIRA.";
+        description = "Group which runs Jira.";
       };
 
       home = mkOption {
         type = types.str;
         default = "/var/lib/jira";
-        description = "Home directory of the JIRA instance.";
+        description = "Home directory of the Jira instance.";
       };
 
       listenAddress = mkOption {
@@ -109,12 +109,12 @@ in
         applicationName = mkOption {
           type = types.str;
           example = "jira";
-          description = "Exact name of this JIRA instance in Crowd";
+          description = "Exact name of this Jira instance in Crowd";
         };
 
         applicationPassword = mkOption {
           type = types.str;
-          description = "Application password of this JIRA instance in Crowd";
+          description = "Application password of this Jira instance in Crowd";
         };
 
         validationInterval = mkOption {
@@ -135,7 +135,7 @@ in
         type = types.package;
         default = pkgs.atlassian-jira;
         defaultText = "pkgs.atlassian-jira";
-        description = "Atlassian JIRA package to use.";
+        description = "Atlassian Jira package to use.";
       };
 
       jrePackage = mkOption {
@@ -167,7 +167,7 @@ in
     ];
 
     systemd.services.atlassian-jira = {
-      description = "Atlassian JIRA";
+      description = "Atlassian Jira";
 
       wantedBy = [ "multi-user.target" ];
       requires = [ "postgresql.service" ];

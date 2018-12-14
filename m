From: "Ben Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/munin: add types to Munin options
Date: Fri, 14 Dec 2018 03:02:14 +0000
Message-ID: <51980.patch.e7c1449ae926@nixpkgs.nixlore.dev>
In-Reply-To: <51980@nixpkgs.nixlore.dev>
References: <51980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51980/commits/e7c1449ae92646723296bf3da12dcc53af8aa272
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some options were missing their types.
---
 nixos/modules/services/monitoring/munin.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
index c65432b4bbf0..bf1be56ee9e1 100644
--- a/nixos/modules/services/monitoring/munin.nix
+++ b/nixos/modules/services/monitoring/munin.nix
@@ -134,6 +134,7 @@ in
 
       enable = mkOption {
         default = false;
+        type = types.bool;
         description = ''
           Enable Munin Node agent. Munin node listens on 0.0.0.0 and
           by default accepts connections only from 127.0.0.1 for security reasons.
@@ -241,6 +242,7 @@ in
 
       enable = mkOption {
         default = false;
+        type = types.bool;
         description = ''
           Enable munin-cron. Takes care of all heavy lifting to collect data from
           nodes and draws graphs to html. Runs munin-update, munin-limits,
@@ -253,6 +255,7 @@ in
 
       extraGlobalConfig = mkOption {
         default = "";
+        type = types.lines;
         description = ''
           <filename>munin.conf</filename> extra global configuration.
           See <link xlink:href='http://guide.munin-monitoring.org/en/latest/reference/munin.conf.html' />.
@@ -265,15 +268,17 @@ in
       };
 
       hosts = mkOption {
-        example = ''
-          [''${config.networking.hostName}]
-          address localhost
-        '';
+        default = "";
+        type = types.lines;
         description = ''
           Definitions of hosts of nodes to collect data from. Needs at least one
           host for cron to succeed. See
           <link xlink:href='http://guide.munin-monitoring.org/en/latest/reference/munin.conf.html' />
         '';
+        example = ''
+          [''${config.networking.hostName}]
+          address localhost
+        '';
       };
 
       extraCSS = mkOption {

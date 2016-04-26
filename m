From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] Conditional ENC JSON file update
Date: Tue, 26 Apr 2016 09:00:32 +0000
Message-ID: <14995.patch.10a0734aec8f@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/10a0734aec8fb29d08c7fc83671cfb0cc10b5074
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Don't touch JSON files if nothing has changed to avoid needless
  rebuilds.
- Fix fc-manage.timer dependencies.
- Make JSON files human-readable.

Re #19852
---
 nixos/modules/flyingcircus/manage/default.nix |  7 ++--
 .../flyingcircus/manage/src/fc-manage.py      | 34 +++++++++++++------
 2 files changed, 27 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/flyingcircus/manage/default.nix b/nixos/modules/flyingcircus/manage/default.nix
index 5d52f4e49cb0..a8a8a4be680f 100644
--- a/nixos/modules/flyingcircus/manage/default.nix
+++ b/nixos/modules/flyingcircus/manage/default.nix
@@ -58,6 +58,8 @@ with lib;
 
       systemd.timers.fc-manage = {
         description = "Timer for fc-manage";
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
         wantedBy = [ "timers.target" ];
         enable = true;
         timerConfig = {
@@ -75,14 +77,11 @@ with lib;
 
       systemd.services.fc-manage = {
         description = "Flying Circus Management Task";
-        wants = [ "network-online.target" ];
-        after = [ "network-online.target" ];
         restartIfChanged = false;
         unitConfig.X-StopOnRemoval = false;
         serviceConfig.Type = "oneshot";
 
         # This configuration is stolen from NixOS' own automatic updater.
-
         environment = config.nix.envVars // {
           inherit (config.environment.sessionVariables) NIX_PATH SSL_CERT_FILE;
           HOME = "/root";
@@ -90,7 +89,7 @@ with lib;
         script = ''
           ${pkgs.fcmanage}/bin/fc-manage ${config.flyingcircus.agent.steps}
           ${pkgs.fcmanage}/bin/fc-resize-root
-          '';
+        '';
       };
     })
   ];
diff --git a/nixos/modules/flyingcircus/manage/src/fc-manage.py b/nixos/modules/flyingcircus/manage/src/fc-manage.py
index 5fe0c612472b..13f8242aa2a2 100755
--- a/nixos/modules/flyingcircus/manage/src/fc-manage.py
+++ b/nixos/modules/flyingcircus/manage/src/fc-manage.py
@@ -2,12 +2,17 @@
 """Update NixOS system configuration from infrastructure or local sources."""
 
 import argparse
+import filecmp
 import json
 import logging
 import os
-import shutil
+import os.path as p
+import tempfile
 import xmlrpc.client
 
+DIRECTORY_URL = (
+    'https://{enc[name]}:{enc[parameters][directory_password]}@'
+    'directory.fcio.net/v2/api/rg-{enc[parameters][resource_group]}')
 
 # TODO
 #
@@ -23,7 +28,6 @@ import xmlrpc.client
 #
 # - better robustness to not leave non-parsable json files around
 
-
 enc = None
 directory = None
 
@@ -39,11 +43,22 @@ def load_enc():
         # i.e. Vagrant. Silently ignore for now.
         return
 
-    directory = xmlrpc.client.Server(
-        'https://{}:{}@directory.fcio.net/v2/api/rg-{}'.format(
-            enc['name'],
-            enc['parameters']['directory_password'],
-            enc['parameters']['resource_group']))
+    directory = xmlrpc.client.Server(DIRECTORY_URL.format(enc=enc))
+
+
+def conditional_update(filename, data):
+    """Updates JSON file on disk only if there is different content."""
+    with tempfile.NamedTemporaryFile(
+            mode='w', suffix='.tmp', prefix=p.basename(filename),
+            dir=p.dirname(filename), delete=False) as tf:
+        json.dump(data, tf, ensure_ascii=False, indent=2, sort_keys=True)
+        os.chmod(tf.fileno(), 0o640)
+    if not(p.exists(filename)):
+        os.rename(tf.name, filename)
+    elif not(filecmp.cmp(filename, tf.name)):
+        os.rename(tf.name, filename)
+    else:
+        os.unlink(tf.name)
 
 
 def write_json(calls):
@@ -52,11 +67,10 @@ def write_json(calls):
         print('Retrieving {} ...'.format(target))
         try:
             data = lookup()
-            with open('/etc/nixos/{}'.format(target), 'w') as f:
-                os.chmod(f.fileno(), 0o640)
-                json.dump(data, f, ensure_ascii=False)
         except Exception:
             logging.exception('Error retrieving data:')
+            continue
+        conditional_update('/etc/nixos/{}'.format(target), data)
 
 
 def system_state():

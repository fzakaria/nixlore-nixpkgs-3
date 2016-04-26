From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] *Really* fixed timers and their dependencies now
Date: Tue, 26 Apr 2016 09:00:50 +0000
Message-ID: <14995.patch.569df97b3163@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/569df97b3163d874dbeaead2991beb5a0108c660
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum... it got me several attempts, but now I'm quite sure I got it
right.

Also cleaned up several instances of hardcoded enc.json paths.

Re #19852
---
 .../flyingcircus/infrastructure/fcio/default.nix   | 14 +++++++++-----
 nixos/modules/flyingcircus/manage/default.nix      |  8 +++++---
 nixos/modules/flyingcircus/manage/src/fc-manage.py | 10 ++++++----
 .../modules/flyingcircus/manage/src/fc-monitor.py  |  8 ++++----
 nixos/modules/flyingcircus/platform/default.nix    |  4 ++--
 nixos/modules/flyingcircus/roles/servicecheck.nix  |  6 ++----
 .../modules/flyingcircus/services/sensu/server.nix |  5 ++++-
 7 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
index 035f7dcdb029..48f30f736476 100644
--- a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
+++ b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
@@ -4,6 +4,10 @@
 
 with lib;
 
+let
+  cfg = config.flyingcircus;
+
+in
 {
   imports = [
       <nixpkgs/nixos/modules/profiles/qemu-guest.nix>
@@ -69,7 +73,7 @@ with lib;
     requiredBy = [ "serial-getty@ttyS0.service" ];
     timerConfig = {
       Unit = "serial-console-liveness.service";
-      OnActiveSec = "1s";
+      OnBootSec = "10m";
       OnUnitActiveSec = "10m";
     };
   };
@@ -81,14 +85,14 @@ with lib;
   };
 
   systemd.services.enc-move-seed = {
-    description = "move ENC seed into final location at /etc/nixos";
+    description = "move ENC seed into its final location";
     wantedBy = [ "fc-manage.service" ];
     serviceConfig.Type = "oneshot";
     script = ''
-      if [[ ! -e /etc/nixos/enc.json && -e /tmp/fc-data/enc.json ]]; then
+      if [[ ! -e ${cfg.enc_path} && -e /tmp/fc-data/enc.json ]]; then
         echo "found ENC seed in /tmp/fc-data"
-        mv /tmp/fc-data/enc.json /etc/nixos/enc.json
-        chmod 0640 /etc/nixos/enc.json
+        mv /tmp/fc-data/enc.json ${cfg.enc_path}
+        chmod 0640 ${cfg.enc_path}
       fi
     '';
   };
diff --git a/nixos/modules/flyingcircus/manage/default.nix b/nixos/modules/flyingcircus/manage/default.nix
index 3cb277d1c868..5d3df8c308c7 100644
--- a/nixos/modules/flyingcircus/manage/default.nix
+++ b/nixos/modules/flyingcircus/manage/default.nix
@@ -5,8 +5,10 @@
 
 with lib;
 
-{
+let
+  cfg = config.flyingcircus;
 
+in {
   options = {
 
     flyingcircus.agent = {
@@ -66,7 +68,7 @@ with lib;
           # networking isn't _really_ up when the timer triggers for the
           # first time even though the 'network-online.target' is waited
           # for.
-          OnActiveSec = "5s";
+          OnStartupSec = "15s";
           OnUnitActiveSec = "10m";
           # Not yet supported by our systemd version.
           # RandomSec = "3m";
@@ -85,7 +87,7 @@ with lib;
           HOME = "/root";
         };
         script = ''
-          ${pkgs.fcmanage}/bin/fc-manage ${config.flyingcircus.agent.steps}
+          ${pkgs.fcmanage}/bin/fc-manage -E ${cfg.enc_path} ${cfg.agent.steps}
           ${pkgs.fcmanage}/bin/fc-resize-root
         '';
       };
diff --git a/nixos/modules/flyingcircus/manage/src/fc-manage.py b/nixos/modules/flyingcircus/manage/src/fc-manage.py
index 13f8242aa2a2..66f3434a1d4e 100755
--- a/nixos/modules/flyingcircus/manage/src/fc-manage.py
+++ b/nixos/modules/flyingcircus/manage/src/fc-manage.py
@@ -32,11 +32,11 @@ enc = None
 directory = None
 
 
-def load_enc():
+def load_enc(enc_path):
     """Tries to read enc.json and establish directory connection."""
     global enc, directory
     try:
-        with open('/etc/nixos/enc.json') as f:
+        with open(enc_path) as f:
             enc = json.load(f)
     except OSError:
         # This environment doesn't seem to support an ENC,
@@ -135,6 +135,8 @@ def main():
     logging.basicConfig()
     build_options = []
     a = argparse.ArgumentParser(description=__doc__)
+    a.add_argument('-E', '--enc-path', default='/etc/nixos/enc.json',
+                   help='path to enc.json (default: %(default)s)')
     a.add_argument('--show-trace', default=False, action='store_true',
                    help='instruct nixos-rebuild to dump tracebacks on failure')
     a.add_argument('-e', '--directory', default=False, action='store_true',
@@ -156,14 +158,14 @@ def main():
         build_options.append('--show-trace')
 
     if args.directory:
-        load_enc()
+        load_enc(args.enc_path)
         update_inventory()
 
     if args.system_state:
         system_state()
 
     # reload ENC data in case update_inventory changed something
-    load_enc()
+    load_enc(args.enc_path)
 
     if args.build:
         globals()[args.build](build_options)
diff --git a/nixos/modules/flyingcircus/manage/src/fc-monitor.py b/nixos/modules/flyingcircus/manage/src/fc-monitor.py
index 0564b833ff6d..8103b8bec690 100755
--- a/nixos/modules/flyingcircus/manage/src/fc-monitor.py
+++ b/nixos/modules/flyingcircus/manage/src/fc-monitor.py
@@ -81,9 +81,8 @@ def handle_result(directory=None, enc=None, **kw):
 def main(argv):
 
     parser = argparse.ArgumentParser(description='Flying Circus Monitoring')
-    parser.add_argument('--enc', action='store',
-                        help='Path to enc.json (default: %(default)s)',
-                        default='/etc/nixos/enc.json')
+    parser.add_argument('-E', '--enc', default='/etc/nixos/enc.json',
+                        help='Path to enc.json (default: %(default)s)')
     subparsers = parser.add_subparsers(help='sub-command help',
                                        dest='subparser_name')
 
@@ -102,7 +101,8 @@ def main(argv):
         parser.print_usage()
         parser.exit("No command given.")
 
-    enc = json.load(open(args.enc, 'r'))
+    with open(args.enc) as f:
+        enc = json.load(f)
     directory = get_directory(
         enc,
         'https://directory.fcio.net/v2/api')  # RING0
diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 313f6f5f9ff5..19ca29d853e4 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -57,8 +57,8 @@ in
     };
 
     flyingcircus.enc_path = mkOption {
-      default = /etc/nixos/enc.json;
-      type = types.path;
+      default = "/etc/nixos/enc.json";
+      type = types.string;
       description = "Where to find the ENC json file.";
     };
 
diff --git a/nixos/modules/flyingcircus/roles/servicecheck.nix b/nixos/modules/flyingcircus/roles/servicecheck.nix
index ba632592d6f4..78d3d2cb2246 100644
--- a/nixos/modules/flyingcircus/roles/servicecheck.nix
+++ b/nixos/modules/flyingcircus/roles/servicecheck.nix
@@ -36,10 +36,8 @@ in
       };
 
       script = ''
-        ${pkgs.fcmanage}/bin/fc-monitor \
-          --enc ${config.flyingcircus.enc_path} \
-          configure-checks
-        '';
+        ${pkgs.fcmanage}/bin/fc-monitor --enc ${cfg.enc_path} configure-checks
+      '';
     };
 
   };
diff --git a/nixos/modules/flyingcircus/services/sensu/server.nix b/nixos/modules/flyingcircus/services/sensu/server.nix
index 13223139a4c1..bcf1b383a849 100644
--- a/nixos/modules/flyingcircus/services/sensu/server.nix
+++ b/nixos/modules/flyingcircus/services/sensu/server.nix
@@ -14,7 +14,10 @@ let
     (x: x.node == "${config.networking.hostName}.gocept.net")
     { password = ""; } { password = ""; } sensu_clients).password;
 
-  directory_handler = "${pkgs.fcmanage}/bin/fc-monitor handle-result";
+  directory_handler = ''
+    ${pkgs.fcmanage}/bin/fc-monitor \
+      --enc ${config.flyingcircus.enc_path} handle-result
+  '';
 
   sensu_server_json = pkgs.writeText "sensu-server.json"
     ''

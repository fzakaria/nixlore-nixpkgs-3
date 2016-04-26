From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] Implement automatic reboot if /reboot is created.
Date: Tue, 26 Apr 2016 09:01:26 +0000
Message-ID: <14995.patch.66f9a84c58f3@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/66f9a84c58f3142030e83c139ce098829280e34c
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/manage/default.nix      |  5 ++++-
 nixos/modules/flyingcircus/manage/src/fc-manage.py | 11 +++++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/manage/default.nix b/nixos/modules/flyingcircus/manage/default.nix
index 99d64bf96ec7..979e23d6c045 100644
--- a/nixos/modules/flyingcircus/manage/default.nix
+++ b/nixos/modules/flyingcircus/manage/default.nix
@@ -21,7 +21,7 @@ in {
 
       steps = mkOption {
         type = types.str;
-        default = "--directory --system-state --channel";
+        default = "--directory --system-state --reboot --channel";
         description = "Steps to run by the agent.";
       };
 
@@ -71,6 +71,9 @@ in {
         '';
       };
 
+      # Remove the reboot marker during a reboot.
+      systemd.tmpfiles.rules = [ "r! /reboot" ];
+
     }
 
     (mkIf config.flyingcircus.agent.enable {
diff --git a/nixos/modules/flyingcircus/manage/src/fc-manage.py b/nixos/modules/flyingcircus/manage/src/fc-manage.py
index 8615fe2be8eb..4d87a70291f8 100755
--- a/nixos/modules/flyingcircus/manage/src/fc-manage.py
+++ b/nixos/modules/flyingcircus/manage/src/fc-manage.py
@@ -133,6 +133,11 @@ def build_dev(build_options):
               ' '.join(build_options)))
 
 
+def ensure_reboot():
+    if os.path.exists('/reboot'):
+        os.system('systemctl reboot')
+
+
 def main():
     logging.basicConfig()
     build_options = []
@@ -146,6 +151,9 @@ def main():
     a.add_argument('-s', '--system-state', default=False, action='store_true',
                    help='dump local system information (like memory size) '
                    'to system_state.json')
+    a.add_argument('-r', '--reboot', default=False, action='store_true',
+                   help='reboot if necessary (if /reboot exists)')
+
     build = a.add_mutually_exclusive_group()
     build.add_argument('-c', '--channel', default=False, dest='build',
                        action='store_const', const='build_channel',
@@ -175,6 +183,9 @@ def main():
     if not args.build and not args.directory and not args.system_state:
         a.error('no action specified')
 
+    if args.reboot:
+        ensure_reboot()
+
 
 if __name__ == '__main__':
     main()

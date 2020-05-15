From: "Roman Sharapov" <dev.Sharapov.Roman@dev.bwater.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/buildbot: enable configurable rotation of twistd.log files
Date: Fri, 15 May 2020 03:43:21 +0000
Message-ID: <87861.patch.98f4c4dbecd9@nixpkgs.nixlore.dev>
In-Reply-To: <87861@nixpkgs.nixlore.dev>
References: <87861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87861/commits/98f4c4dbecd9317ec72a8d05b4d0b0836e52bbd3
X-GitHub-Login: RomanSharapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current implementation, there's no possibility to modify the
default parameters for twistd.log rotation.

By default twistd rotates its log files when they reach 1M and keep
all of them what leads to generating a ton of log files in the buildbotDir
folder.

In order to avoid disk overflow and have a predictable log rotation,
I created this patch  which parametrizes log rotation settings and
tailors them into buildbot.tac file which is used by twisd daemon.
---
 .../buildbot/master.nix                       | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
index e3da3092d459..0ec93414009e 100644
--- a/nixos/modules/services/continuous-integration/buildbot/master.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/master.nix
@@ -37,21 +37,32 @@ let
     import os
 
     from twisted.application import service
+    from twisted.python.log import ILogObserver, FileLogObserver
+    from twisted.python.logfile import LogFile
     from buildbot.master import BuildMaster
 
     basedir = '${cfg.buildbotDir}'
 
     configfile = '${cfg.masterCfg}'
 
+    rotateLength = ${toString cfg.logRotateLength}
+    maxRotatedFiles = ${toString cfg.logMaxRotateFiles}
+
     # Default umask for server
     umask = None
 
     # note: this line is matched against to check that this is a buildmaster
     # directory; do not edit it.
     application = service.Application('buildmaster')
+    logfile = LogFile.fromFullPath(os.path.join(basedir, "twistd.log"),
+                                   rotateLength=rotateLength,
+                                   maxRotatedFiles=maxRotatedFiles)
+    application.setComponent(ILogObserver, FileLogObserver(logfile).emit)
 
     m = BuildMaster(basedir, configfile, umask)
     m.setServiceParent(application)
+    m.log_rotation.rotateLength = rotateLength
+    m.log_rotation.maxRotatedFiles = maxRotatedFiles
   '';
 
 in {
@@ -96,6 +107,18 @@ in {
         example = "/etc/nixos/buildbot/master.cfg";
       };
 
+      logRotateLength = mkOption {
+        type = types.int;
+        description = "Size of the twistd log file in bytes where it rotates.";
+        default = 10000000;
+      };
+
+      logMaxRotateFiles = mkOption {
+        type = types.int;
+        description = "Maximum number of log files twistd creates.";
+        default = 10;
+      };
+
       schedulers = mkOption {
         type = types.listOf types.str;
         description = "List of Schedulers.";

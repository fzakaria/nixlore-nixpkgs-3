From: "gerrydoro" <gerrydoro97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pcp: fix pmlogger-daily failing on store paths in pcp.conf
Date: Fri, 20 Nov 2026 00:05:39 +0000
Message-ID: <590676.patch.cda4f17b0ce5@nixpkgs.nixlore.dev>
In-Reply-To: <590676@nixpkgs.nixlore.dev>
References: <590676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590676/commits/cda4f17b0ce595048dd80f99e57bfce5e4985768
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120000539.sibgXJ3kgSk26tmXB25AazSJm6Gcmxyowwlxy6jOtvI@z>

The packaged pcp.conf points PCP_REMOTE_ARCHIVE_DIR and PCP_SA_DIR at
read-only store paths.  pmlogger_daily's do_compress cds into the
former and exits 1 when that fails, so the nightly maintenance job
fails on every NixOS host, and the pmlogger_daily_report callback
would write its reports into the latter.

pcp.env leaves variables already set in the environment untouched,
so override both to /var/log/pcp subdirectories and create the
reports directory via tmpfiles.

Also add which to the services' PATH: pmlogger_daily probes helper
executables with which(1) when registering merge callbacks, and
without it the pmlogger_daily_report callback is never registered.

Assisted-By: Qwen4 35B-A3B on omlx with OpenCode
---
 nixos/modules/services/monitoring/pcp.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/monitoring/pcp.nix b/nixos/modules/services/monitoring/pcp.nix
index b27dc8c52f2c..f751b5d4488d 100644
--- a/nixos/modules/services/monitoring/pcp.nix
+++ b/nixos/modules/services/monitoring/pcp.nix
@@ -29,6 +29,8 @@ let
     tmpDir = "/var/lib/pcp/tmp";
     runDir = "/run/pcp";
     archiveDir = "/var/log/pcp/pmlogger";
+    remoteArchiveDir = "/var/log/pcp/pmproxy";
+    saDir = "/var/log/pcp/sa";
   };
 
   pmdaEntries = lib.concatStringsSep "\n" (
@@ -71,6 +73,12 @@ let
     PCP_TMP_DIR = paths.tmpDir;
     PCP_RUN_DIR = paths.runDir;
     PCP_ARCHIVE_DIR = paths.archiveDir;
+    # The packaged pcp.conf points these at (read-only) store paths; the
+    # maintenance scripts (pmlogger_daily) cd into the first and write
+    # daily reports into the second.  pcp.env leaves variables already
+    # set in the environment untouched, so overriding them here works.
+    PCP_REMOTE_ARCHIVE_DIR = paths.remoteArchiveDir;
+    PCP_SA_DIR = paths.saDir;
     PWDCMND = "pwd";
   };
 
@@ -131,6 +139,9 @@ let
     pkgs.findutils
     pkgs.util-linux
     pkgs.procps
+    # The PCP maintenance scripts (pmlogger_daily, ...) probe for helper
+    # executables with which(1) when registering callbacks
+    pkgs.which
     cfg.package
   ];
 in
@@ -281,6 +292,7 @@ in
       "d /var/log/pcp/pmlogger 0775 pcp pcp -"
       "d /var/log/pcp/pmie     0775 pcp pcp -"
       "d /var/log/pcp/pmproxy  0775 pcp pcp -"
+      "d /var/log/pcp/sa       0775 pcp pcp -"
       "d /run/pcp              0775 pcp pcp -"
       "L+ /var/lib/pcp/pmns    - - - - ${cfg.package}/var/lib/pcp/pmns"
       "L+ /var/lib/pcp/pmdas   - - - - ${cfg.package}/var/lib/pcp/pmdas"

From: "gerrydoro" <gerrydoro97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pcp: fix runtime paths seen by libpcp consumers and /run/pcp ownership
Date: Fri, 20 Nov 2026 00:05:40 +0000
Message-ID: <590676.patch.814932e9b207@nixpkgs.nixlore.dev>
In-Reply-To: <590676@nixpkgs.nixlore.dev>
References: <590676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590676/commits/814932e9b207bf8aead125dd482811b8c02de5b1
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120000540.4x8TZ1EpUVt1BRaBw_c7i-NwLgeeVcTlCS-CY5FcgBI@z>

The packaged pcp.conf bakes in build-time store paths.  libpcp
consumers (pmpost, ...) read the conf file directly and do not
consult the environment, so pmpost failed to post messages
("cannot create directory /nix/store/...: Read-only file system").
Generate a pcp.conf with the path variables rewritten to the runtime
locations instead of pointing PCP_CONF at the packaged file.

Also drop RuntimeDirectory = "pcp" from pmcd: it resets /run/pcp to
root:root on every start, overriding the tmpfiles rule, and the
pmlogger_daily -K run that pmlogger_check invokes as the pcp user
then cannot write its pid file there.  The tmpfiles rule already
creates the directory with the ownership the scripts need.

Assisted-By: Qwen4 35B-A3B on omlx with OpenCode
---
 nixos/modules/services/monitoring/pcp.nix | 43 +++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/pcp.nix b/nixos/modules/services/monitoring/pcp.nix
index f751b5d4488d..af8a69448fa3 100644
--- a/nixos/modules/services/monitoring/pcp.nix
+++ b/nixos/modules/services/monitoring/pcp.nix
@@ -7,7 +7,6 @@
 let
   cfg = config.services.pcp;
 
-  pcpConf = "${cfg.package}/share/pcp/etc/pcp.conf";
   pcpDir = "${cfg.package}/share/pcp";
 
   # PMDA domain numbers
@@ -33,6 +32,43 @@ let
     saDir = "/var/log/pcp/sa";
   };
 
+  # The packaged pcp.conf bakes in build-time store paths.  libpcp
+  # consumers (pmpost, ...) read the conf file directly and do not
+  # consult the environment, so rewrite the path variables to the
+  # runtime locations (the same ones the services get via pcpEnv).
+  pcpConfOverrides = {
+    PCP_LOG_DIR = paths.logDir;
+    PCP_VAR_DIR = paths.varDir;
+    PCP_TMP_DIR = paths.tmpDir;
+    PCP_RUN_DIR = paths.runDir;
+    PCP_ARCHIVE_DIR = paths.archiveDir;
+    PCP_REMOTE_ARCHIVE_DIR = paths.remoteArchiveDir;
+    PCP_SA_DIR = paths.saDir;
+  };
+
+  pcpConf = pkgs.writeText "pcp.conf" (
+    lib.concatStringsSep "\n" (
+      map
+        (
+          line:
+          let
+            name = lib.head (lib.splitString "=" line);
+          in
+          if lib.hasAttr name pcpConfOverrides then "${name}=${pcpConfOverrides.${name}}" else line
+        )
+        # builtins.readFile propagates the store path context of the
+        # file to the result and lib.splitString propagates it further
+        # to every fragment; a fragment like "#" then makes
+        # builtins.hasAttr fail with "not allowed to refer to a store
+        # path", so drop the context up front.
+        (
+          lib.splitString "\n" (
+            builtins.unsafeDiscardStringContext (builtins.readFile "${cfg.package}/share/pcp/etc/pcp.conf")
+          )
+        )
+    )
+  );
+
   pmdaEntries = lib.concatStringsSep "\n" (
     lib.mapAttrsToList (
       name: pmda:
@@ -331,7 +367,10 @@ in
         Type = if hasBccPmda then "simple" else "forking";
         ExecStart = "${cfg.package}/libexec/pcp/bin/pmcd" + lib.optionalString hasBccPmda " -f -q 60 -t 30";
         Restart = "on-failure";
-        RuntimeDirectory = "pcp";
+        # /run/pcp comes from the tmpfiles rules above (pcp:pcp):
+        # pmlogger_check invokes pmlogger_daily -K as the pcp user,
+        # which needs to write its pid file there.  A RuntimeDirectory
+        # here would reset the ownership to root on every start.
         StateDirectory = "pcp";
       }
       // lib.optionalAttrs (!hasBccPmda) {

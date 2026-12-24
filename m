From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] nixos/nsswitch: correct subid handling
Date: Thu, 24 Dec 2026 09:06:03 +0000
Message-ID: <606823.patch.f883e7a79c21@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/f883e7a79c21f3f4b067870a15e8dcd52f439f02
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090603.MsOI2wJJWT_AiaVKdU3hQPOXNjITTy-XQbVRtmJxWcc@z>

Subuids and subgids can be customized via the nsswitch.conf file, but do
so with the "subid:" key. shadow-utils doesn't accept multiple entries,
so instead of a list starting with "files", it is instead a string that
defaults to "files".
---
 nixos/modules/config/nsswitch.nix | 32 +++++++++----------------------
 1 file changed, 9 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index 9b4438c833fb..41a2566a4a20 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -94,34 +94,23 @@
         default = [ ];
       };
 
-      subuid = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
+      subid = lib.mkOption {
+        type = lib.types.str;
         description = ''
-          List of subuid entries to configure in {file}`/etc/nsswitch.conf`.
-
-          Note that "files" is always prepended.
+          The subid entry to configure in {file}`/etc/nsswitch.conf`.
+          This option is understood by the `new{u,g}idmap` programs.
 
-          This option only takes effect if nscd is enabled.
+          Unlike the other nsswitch options, this only accepts a single entry.
         '';
-        default = [ ];
-      };
-
-      subgid = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
-        description = ''
-          List of subgid entries to configure in {file}`/etc/nsswitch.conf`.
-
-          Note that "files" is always prepended.
-
-          This option only takes effect if nscd is enabled.
-        '';
-        default = [ ];
+        default = "files";
       };
     };
   };
 
   imports = [
     (lib.mkRenamedOptionModule [ "system" "nssHosts" ] [ "system" "nssDatabases" "hosts" ])
+    (lib.mkRemovedOptionModule [ "system" "nssDatabases" "subuid" ] "use system.nssDatabases.subid")
+    (lib.mkRemovedOptionModule [ "system" "nssDatabases" "subgid" ] "use system.nssDatabases.subid")
   ];
 
   config = {
@@ -153,8 +142,7 @@
       protocols: files
       rpc:       files
 
-      subuid:    ${lib.concatStringsSep " " config.system.nssDatabases.subuid}
-      subgid:    ${lib.concatStringsSep " " config.system.nssDatabases.subgid}
+      subid:     ${config.system.nssDatabases.subid}
     '';
 
     system.nssDatabases = {
@@ -167,8 +155,6 @@
         (lib.mkOrder 1499 [ "dns" ])
       ];
       services = lib.mkBefore [ "files" ];
-      subuid = lib.mkBefore [ "files" ];
-      subgid = lib.mkBefore [ "files" ];
     };
   };
 }

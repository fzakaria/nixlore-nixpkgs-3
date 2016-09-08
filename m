From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] security.hidepid: reindent
Date: Thu, 08 Sep 2016 15:34:44 +0000
Message-ID: <18444.patch.0dffdaaae520@nixpkgs.nixlore.dev>
In-Reply-To: <18444@nixpkgs.nixlore.dev>
References: <18444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18444/commits/0dffdaaae52061bf7156be39706c773a37d31b08
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/hidepid.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/security/hidepid.nix b/nixos/modules/security/hidepid.nix
index 8f2df380cfe8..dd4a2a07d460 100644
--- a/nixos/modules/security/hidepid.nix
+++ b/nixos/modules/security/hidepid.nix
@@ -3,18 +3,20 @@ with lib;
 
 {
   options = {
-    security.hideProcessInformation = mkEnableOption "" // { description = ''
-      Restrict access to process information to the owning user.  Enabling
-      this option implies, among other things, that command-line arguments
-      remain private.  This option is recommended for most systems, unless
-      there's a legitimate reason for allowing unprivileged users to inspect
-      the process information of other users.
+    security.hideProcessInformation = mkEnableOption "" // {
+      description = ''
+        Restrict access to process information to the owning user.  Enabling
+        this option implies, among other things, that command-line arguments
+        remain private.  This option is recommended for most systems, unless
+        there's a legitimate reason for allowing unprivileged users to inspect
+        the process information of other users.
 
-      Members of the group "proc" are exempt from process information hiding.
-      To allow a service to run without process information hiding, add "proc"
-      to its supplementary groups via
-      <option>systemd.services.&lt;name?&gt;.serviceConfig.SupplementaryGroups</option>.
-    ''; };
+        Members of the group "proc" are exempt from process information hiding.
+        To allow a service to run without process information hiding, add "proc"
+        to its supplementary groups via
+        <option>systemd.services.&lt;name?&gt;.serviceConfig.SupplementaryGroups</option>.
+      '';
+    };
   };
 
   config = mkIf config.security.hideProcessInformation {

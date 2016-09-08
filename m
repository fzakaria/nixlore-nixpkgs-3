From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] security.hidepid: make default
Date: Thu, 08 Sep 2016 15:34:45 +0000
Message-ID: <18444.patch.70ee498f2641@nixpkgs.nixlore.dev>
In-Reply-To: <18444@nixpkgs.nixlore.dev>
References: <18444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18444/commits/70ee498f2641991e7ef31b2da48834bdee36155f
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the description states this is recommended unless theres a real
need, we should make it the default.
---
 nixos/doc/manual/release-notes/rl-1609.xml | 6 ++++++
 nixos/modules/security/hidepid.nix         | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1609.xml b/nixos/doc/manual/release-notes/rl-1609.xml
index 70759ee25f86..b6ac0324e65a 100644
--- a/nixos/doc/manual/release-notes/rl-1609.xml
+++ b/nixos/doc/manual/release-notes/rl-1609.xml
@@ -90,6 +90,12 @@ following incompatible changes:</para>
     Use <literal>security.audit.enable = true;</literal> to explicitly enable it.</para>
   </listitem>
 
+  <listitem>
+    <para>Process information hiding is now enabled by default.
+    Use <literal>security.hideProcessInformation.enable = false;</literal>
+    to explicitly disable it.</para>
+  </listitem>
+
 </itemizedlist>
 
 
diff --git a/nixos/modules/security/hidepid.nix b/nixos/modules/security/hidepid.nix
index dd4a2a07d460..7927d74965c9 100644
--- a/nixos/modules/security/hidepid.nix
+++ b/nixos/modules/security/hidepid.nix
@@ -3,7 +3,9 @@ with lib;
 
 {
   options = {
-    security.hideProcessInformation = mkEnableOption "" // {
+    security.hideProcessInformation = mkOption {
+      default = true;
+      example = false;
       description = ''
         Restrict access to process information to the owning user.  Enabling
         this option implies, among other things, that command-line arguments
@@ -16,6 +18,7 @@ with lib;
         to its supplementary groups via
         <option>systemd.services.&lt;name?&gt;.serviceConfig.SupplementaryGroups</option>.
       '';
+      type = types.bool;
     };
   };
 

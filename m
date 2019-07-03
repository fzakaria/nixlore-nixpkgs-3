From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 00:41:03 +0000
Message-ID: <64209.patch.baa80f64564e@nixpkgs.nixlore.dev>
In-Reply-To: <64209@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209/commits/baa80f64564e5e3b56a6b1a86b4ee8d3763fbd65
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the following hypothetical:

> Nix allows any user to install software in to their PATH. A crafty
> person with malicious intent could use Nix to alter the installed
> software of a given user without editing their PATH, and without any
> "writable" user directories in the PATH.

This change explicitly sets sudo's PATH to only include root installed
software. This at least reduces the chances of that hypothetical
coming true.

Tested and seemed to work a treat. Also easy to roll back if it is
unwanted.
---
 nixos/doc/manual/release-notes/rl-1909.xml | 17 ++++++++++
 nixos/modules/security/sudo.nix            | 36 ++++++++++++++++++++++
 2 files changed, 53 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 3c0699b4b539..c95206662bb3 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -23,6 +23,23 @@
      End of support is planned for end of April 2020, handing over to 20.03.
     </para>
    </listitem>
+
+   <listitem>
+    <para>
+      <command>sudo</command> now defaults to setting a
+      <literal>secure_path</literal> via
+      <option>security.sudo.enableSecurePath</option>. The default
+      secure path includes only software installed by root
+      (<option>security.sudo.securePathEntries</option>).
+      Specifically, this defaults to including the default profile
+      (<filename>/nix/var/nix/profiles/default/bin</filename>), the
+      current system's <option>environment.systemPackages</option>
+      (<filename>/run/current-system/sw/bin</filename>), and setuid
+      wrapped programs in <option>security.wrappers</option>
+      (<filename>/run/wrappers/bin</filename>).
+    </para>
+   </listitem>
+
    <listitem>
     <para>
      PHP now defaults to PHP 7.3, updated from 7.2.
diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 573588aaeecc..636b03dbd181 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -42,6 +42,37 @@ in
         '';
     };
 
+    security.sudo.enableSecurePath = mkOption {
+      type = types.bool;
+      default = true;
+      description =
+        ''
+          Restrict <command>sudo</command>'s default path to software
+          paths listed in <option>security.sudo.securePathEntries</option>.
+          By default, this list contains only software installed by root.
+        '';
+    };
+
+    security.sudo.securePathEntries = mkOption {
+      type = types.listOf types.string;
+      default = [
+        config.security.wrapperDir
+        "/nix/var/nix/profiles/default/bin"
+        "/run/current-system/sw/bin"
+      ];
+      description =
+        ''
+          Paths to include in <command>sudo</command>'s path.
+
+          By default, it includes the default profile
+          (<filename>/nix/var/nix/profiles/default/bin</filename>),
+          the current system's <option>environment.systemPackages</option>
+          (<filename>/run/current-system/sw/bin</filename>), and setuid
+          wrapped programs in <option>security.wrappers</option>
+          (<filename>${config.security.wrapperDir}</filename>).
+        '';
+    };
+
     security.sudo.wheelNeedsPassword = mkOption {
       type = types.bool;
       default = true;
@@ -185,6 +216,11 @@ in
         # Keep SSH_AUTH_SOCK so that pam_ssh_agent_auth.so can do its magic.
         Defaults env_keep+=SSH_AUTH_SOCK
 
+        ${if cfg.enableSecurePath then ''
+        # Remove arbitrary user programs from the PATH
+        Defaults secure_path="${concatStringsSep ":" cfg.securePathEntries}"
+
+        '' else ""}
         # "root" is allowed to do anything.
         root        ALL=(ALL:ALL) SETENV: ALL
 

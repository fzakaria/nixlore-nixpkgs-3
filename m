From: "Brice Waegeneire" <brice.wge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pam: safe defaults for pam_ssh_agent_auth
Date: Fri, 31 May 2019 16:18:04 +0000
Message-ID: <62317.patch.fdecc4d6397d@nixpkgs.nixlore.dev>
In-Reply-To: <62317@nixpkgs.nixlore.dev>
References: <62317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62317/commits/fdecc4d6397daa048a30d7cc3585c62bc1f9730e
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces option security.pam.enableSSHAgentAuth with
security.pam.sshAgentAuth.{enable,authorizedKeys} defaulting to
safe defaults.
---
 nixos/doc/manual/release-notes/rl-1909.xml | 13 +++++++
 nixos/modules/security/pam.nix             | 42 ++++++++++++++++++++--
 2 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 097863f0f4b1..e07df3fcc0f1 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -119,6 +119,19 @@
       and <option>services.limesurvey.virtualHost</option> options.
     </para>
    </listitem>
+   <listitem>
+     <para>
+       The <option>security.pam.enableSSHAgentAuth</option> module has been
+       removed because it allowed a privilege escalation from any program running as the user.
+       The options replacing it don't have the same default and may lock you out of your
+       system, be extremly careful when migrating!
+       <option>security.pam.sshAgentAuth.enable</option> and
+       <option>security.pam.sshAgentAuth.authorizedKeys</option> are replacing it but the
+       default authorized key files is now <literal>/etc/ssh/authorized_keys.d/%u</literal>
+       instead of
+       <literal>/.ssh/authorized_keys:~/.ssh/authorized_keys2:/etc/ssh/authorized_keys.d/%u</literal>.
+     </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 89e71c5136e4..3e7cf46808b7 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -340,8 +340,8 @@ let
               "auth required pam_wheel.so use_uid"}
           ${optionalString cfg.logFailures
               "auth required pam_tally.so"}
-          ${optionalString (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth)
-              "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=~/.ssh/authorized_keys:~/.ssh/authorized_keys2:/etc/ssh/authorized_keys.d/%u"}
+          ${optionalString (config.security.pam.sshAgentAuth.enable && cfg.sshAgentAuth)
+              "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${concatStringsSep ":" config.security.pam.sshAgentAuth.authorizedKeysFiles}"}
           ${optionalString cfg.fprintAuth
               "auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so"}
           ${let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth
@@ -544,6 +544,8 @@ in
       default = false;
       description =
         ''
+          Deprecated option, see release note for 19.09.
+
           Enable sudo logins if the user's SSH agent provides a key
           present in <filename>~/.ssh/authorized_keys</filename>.
           This allows machines to exclusively use SSH keys instead of
@@ -551,6 +553,31 @@ in
         '';
     };
 
+    security.pam.sshAgentAuth = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Enable sudo logins if the user's SSH agent provides a key
+          present in <option>security.pam.sshAgentAuth</option>.
+          This allows machines to exclusively use SSH keys instead of
+          passwords.
+        '';
+      };
+
+      authorizedKeysFiles = mkOption {
+        type = types.listOf types.str;
+        default = [ "/etc/ssh/authorized_keys.d/%u" ];
+        description = ''
+          Files from which authorized keys are read, supporting some <link
+          xlink:href="https://github.com/jbeverly/pam_ssh_agent_auth/blob/6d4b682d3f37e494f7431f61b806ca4c587eb13d/pam_ssh_agent_auth.pod#expansions">expansions</link>.
+          Note that setting it to a user writable file with <literal>~</literal>
+          or <literal>%h</literal> may lead to a privilege escalation for any
+          program running as a user.
+        '';
+      };
+    };
+
     security.pam.enableOTPW = mkOption {
       default = false;
       description = ''
@@ -719,6 +746,14 @@ in
 
   config = {
 
+    assertions = [
+      { assertion = !config.security.pam.enableSSHAgentAuth;
+        message = ''
+          This option has been deprecated due to a security vunerability. Read
+          the 19.09 release notes for more informations and the replacing options.
+        ''; }
+    ];
+
     environment.systemPackages =
       # Include the PAM modules in the system path mostly for the manpages.
       [ pkgs.pam ]
@@ -727,7 +762,8 @@ in
       ++ optionals config.krb5.enable [pam_krb5 pam_ccreds]
       ++ optionals config.security.pam.enableOTPW [ pkgs.otpw ]
       ++ optionals config.security.pam.oath.enable [ pkgs.oathToolkit ]
-      ++ optionals config.security.pam.u2f.enable [ pkgs.pam_u2f ];
+      ++ optionals config.security.pam.u2f.enable [ pkgs.pam_u2f ]
+      ++ optionals config.security.pam.sshAgentAuth.enable [ pkgs.pam_ssh_agent_auth ];
 
     boot.supportedFilesystems = optionals config.security.pam.enableEcryptfs [ "ecryptfs" ];
 

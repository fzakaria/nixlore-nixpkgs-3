From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] nixos: change programs.ssh so that it would stop evaluating x11-ssh-askpass when no X11 is present
Date: Tue, 24 Mar 2015 22:17:46 +0000
Message-ID: <6969.patch.c205ce8eba4b@nixpkgs.nixlore.dev>
In-Reply-To: <6969@nixpkgs.nixlore.dev>
References: <6969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6969/commits/c205ce8eba4bfb1a96c6b2dc35f5df738dfa64d8
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssh.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 6ca73eea5f6f..c6acfa191157 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -27,9 +27,14 @@ in
     programs.ssh = {
 
       askPassword = mkOption {
-        type = types.string;
-        default = "${pkgs.x11_ssh_askpass}/libexec/x11-ssh-askpass";
-        description = ''Program used by SSH to ask for passwords.'';
+        type = types.nullOr types.string;
+        description = ''
+          Program used by SSH to ask for passwords when it is being run without a tty (e.g. from <filename>.xsession</filename>).
+          With this option set to null SSH will simply return with an error in this kind of situation.
+
+          The default is <command>x11-ssh-askpass</command> when <option>services.xserver.enable</option> is on,
+          and null otherwise.
+        '';
       };
 
       forwardX11 = mkOption {
@@ -103,6 +108,12 @@ in
         message = "cannot enable X11 forwarding without setting XAuth location";
       };
 
+    programs.ssh.askPassword = mkDefault (
+      if config.services.xserver.enable
+      then "${pkgs.x11_ssh_askpass}/libexec/x11-ssh-askpass"
+      else null
+    );
+
     environment.etc =
       [ { # SSH configuration.  Slight duplication of the sshd_config
           # generation in the sshd service.
@@ -137,7 +148,7 @@ in
         # Allow ssh-agent to ask for confirmation. This requires the
         # unit to know about the user's $DISPLAY (via ‘systemctl
         # import-environment’).
-        environment.SSH_ASKPASS = optionalString config.services.xserver.enable askPasswordWrapper;
+        environment.SSH_ASKPASS = optionalString (askPassword != null) askPasswordWrapper;
         environment.DISPLAY = "fake"; # required to make ssh-agent start $SSH_ASKPASS
       };
 
@@ -148,7 +159,7 @@ in
         fi
       '';
 
-    environment.interactiveShellInit = optionalString config.services.xserver.enable
+    environment.interactiveShellInit = optionalString (askPassword != null)
       ''
         export SSH_ASKPASS=${askPassword}
       '';

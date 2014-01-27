From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: Append extraConfig to the generated config
Date: Mon, 27 Jan 2014 08:56:40 +0000
Message-ID: <1610.patch.dea2cda6a6e2@nixpkgs.nixlore.dev>
In-Reply-To: <1610@nixpkgs.nixlore.dev>
References: <1610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1610/commits/dea2cda6a6e2ecc3bbf75c66873aa814e7d015ad
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the extraConfig specified by the user is appended to the
beginning of the generate extraConfig. This behavior is not suitable as
any Match declarations specified in the extraConfig will break the
generated config. This is due to the way sshd parses statements after
the Match directive and groups them under the Match. Since there is no
method for closing a Match block, these must occur at the bottom of the
configuration file.
---
 .../modules/services/networking/ssh/sshd.nix  | 87 ++++++++++---------
 1 file changed, 45 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 85b6ab1efecf..a1a3ac556e24 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -23,6 +23,50 @@ let
     )
   );
 
+  configFile = pkgs.writeText "sshd_config"
+    ''
+      PidFile /run/sshd.pid
+
+      Protocol 2
+
+      UsePAM yes
+
+      AddressFamily ${if config.networking.enableIPv6 then "any" else "inet"}
+      ${concatMapStrings (port: ''
+        Port ${toString port}
+      '') cfg.ports}
+
+      ${optionalString cfgc.setXAuthLocation ''
+          XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
+      ''}
+
+      ${if cfg.forwardX11 then ''
+        X11Forwarding yes
+      '' else ''
+        X11Forwarding no
+      ''}
+
+      ${optionalString cfg.allowSFTP ''
+        Subsystem sftp ${pkgs.openssh}/libexec/sftp-server
+      ''}
+
+      PermitRootLogin ${cfg.permitRootLogin}
+      GatewayPorts ${cfg.gatewayPorts}
+      PasswordAuthentication ${if cfg.passwordAuthentication then "yes" else "no"}
+      ChallengeResponseAuthentication ${if cfg.challengeResponseAuthentication then "yes" else "no"}
+
+      PrintMotd no # handled by pam_motd
+
+      AuthorizedKeysFile ${toString cfg.authorizedKeysFiles}
+
+      ${flip concatMapStrings cfg.hostKeys (k: ''
+        HostKey ${k.path}
+      '')}
+
+      ${cfg.extraConfig}
+    '';
+
+
   userOptions = {
 
     openssh.authorizedKeys = {
@@ -274,7 +318,7 @@ in
         serviceConfig =
           { ExecStart =
               "${pkgs.openssh}/sbin/sshd " +
-              "-f ${pkgs.writeText "sshd_config" cfg.extraConfig}";
+              "-f ${configFile}";
             Restart = "always";
             Type = "forking";
             KillMode = "process";
@@ -293,47 +337,6 @@ in
     services.openssh.authorizedKeysFiles =
       [ ".ssh/authorized_keys" ".ssh/authorized_keys2" "/etc/ssh/authorized_keys.d/%u" ];
 
-    services.openssh.extraConfig =
-      ''
-        PidFile /run/sshd.pid
-
-        Protocol 2
-
-        UsePAM yes
-
-        AddressFamily ${if config.networking.enableIPv6 then "any" else "inet"}
-        ${concatMapStrings (port: ''
-          Port ${toString port}
-        '') cfg.ports}
-
-        ${optionalString cfgc.setXAuthLocation ''
-            XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
-        ''}
-
-        ${if cfg.forwardX11 then ''
-          X11Forwarding yes
-        '' else ''
-          X11Forwarding no
-        ''}
-
-        ${optionalString cfg.allowSFTP ''
-          Subsystem sftp ${pkgs.openssh}/libexec/sftp-server
-        ''}
-
-        PermitRootLogin ${cfg.permitRootLogin}
-        GatewayPorts ${cfg.gatewayPorts}
-        PasswordAuthentication ${if cfg.passwordAuthentication then "yes" else "no"}
-        ChallengeResponseAuthentication ${if cfg.challengeResponseAuthentication then "yes" else "no"}
-
-        PrintMotd no # handled by pam_motd
-
-        AuthorizedKeysFile ${toString cfg.authorizedKeysFiles}
-
-        ${flip concatMapStrings cfg.hostKeys (k: ''
-          HostKey ${k.path}
-        '')}
-      '';
-
     assertions = [{ assertion = if cfg.forwardX11 then cfgc.setXAuthLocation else true;
                     message = "cannot enable X11 forwarding without setting xauth location";}];
 

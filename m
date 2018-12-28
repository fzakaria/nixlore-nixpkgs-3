From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshd: Add user options for ForceCommand and ChrootDirectory
Date: Fri, 28 Dec 2018 21:58:46 +0000
Message-ID: <53024.patch.b979349eac7e@nixpkgs.nixlore.dev>
In-Reply-To: <53024@nixpkgs.nixlore.dev>
References: <53024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53024/commits/b979349eac7e4687236796bb818684f9ecde7d01
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/ssh/sshd.nix  | 30 ++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 0f9d2420903b..b54db6add95e 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -56,6 +56,22 @@ let
       };
     };
 
+    openssh.forceCommand = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = "Force execution of this command when the user logs in over ssh.
+See <literal>man sshd_config</literal> for more details.";
+      example = "internal-sftp";
+    };
+
+    openssh.chrootDirectory = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = "Chroot to directory after successfull login of this user.
+See <literal>man sshd_config</literal> for more details.";
+      example = "%h";
+    };
+
   };
 
   authKeysFiles = let
@@ -71,6 +87,18 @@ let
     ));
   in listToAttrs (map mkAuthKeyFile usersWithKeys);
 
+  matchBlocks = let
+    mkMatchBlock = u: ''
+      Match User ${u.name}
+      ${optionalString (u.openssh.forceCommand != null) "ForceCommand ${u.openssh.forceCommand}"}
+      ${optionalString (u.openssh.chrootDirectory != null) "ChrootDirectory ${u.openssh.chrootDirectory}"}
+    '';
+
+    usersWithForceCmdOrChrootDir = attrValues (flip filterAttrs config.users.users (n: u:
+      u.openssh.forceCommand != null || u.openssh.chrootDirectory != null
+    ));
+  in concatMapStringsSep "\n" mkMatchBlock usersWithForceCmdOrChrootDir;
+
 in
 
 {
@@ -356,7 +384,7 @@ in
 
     environment.etc = authKeysFiles //
       { "ssh/moduli".source = cfg.moduliFile;
-        "ssh/sshd_config".source = sshconf;
+        "ssh/sshd_config".text = concatStringsSep "\n" [ cfg.extraConfig matchBlocks ];
       };
 
     systemd =

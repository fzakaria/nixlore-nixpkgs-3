From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: add StreamLocalBindUnlink option
Date: Mon, 15 Oct 2018 05:04:49 +0000
Message-ID: <48447.patch.79a1708deb46@nixpkgs.nixlore.dev>
In-Reply-To: <48447@nixpkgs.nixlore.dev>
References: <48447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48447/commits/79a1708deb4661ab43fd80f148596b70588dd183
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed on the server side for forwarding GnuPG agent connections over ssh to behave properly.
---
 nixos/modules/services/networking/ssh/sshd.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index c16fbe8a52fa..9ede83d6fbcf 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -110,6 +110,15 @@ in
         '';
       };
 
+      streamLocalBindUnlink = mkOption {
+        type = types.enum ["yes" "no"];
+        default = "no";
+        description = ''
+          Whether to remove an existing Unix-domain socket before creating a
+          new one. Only relevant when port-forwarding to a UNIX domain socket.
+        '';
+      };
+
       permitRootLogin = mkOption {
         default = "prohibit-password";
         type = types.enum ["yes" "without-password" "prohibit-password" "forced-commands-only" "no"];
@@ -446,6 +455,8 @@ in
           X11Forwarding no
         ''}
 
+        StreamLocalBindUnlink ${cfg.streamLocalBindUnlink}
+
         ${optionalString cfg.allowSFTP ''
           Subsystem sftp ${cfgc.package}/libexec/sftp-server ${concatStringsSep " " cfg.sftpFlags}
         ''}

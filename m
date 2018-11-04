From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: Add pkcs11 support for ssh agent
Date: Sun, 04 Nov 2018 15:50:15 +0000
Message-ID: <49755.patch.1827202a31f2@nixpkgs.nixlore.dev>
In-Reply-To: <49755@nixpkgs.nixlore.dev>
References: <49755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49755/commits/1827202a31f2606591cb1074cc240e6734cb77c8
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssh-agent needs to get an explicit, non-symlinked whitelist of
directories that contains pkcs11 providers (which are shared libraries).
By default this is /lib and /usr/lib, which of course have no effect
in NixOS.

When the user tries to explicitly override this whitelist using
the -P flag of ssh-agent, and set it to
  -P /run/current-system/sw/lib/*
this will still not work, as the ssh-add command resolves symlinks
before sending a request to ssh-agent. e.g.

ssh-add -s /run/current-system/sw/lib/opensc-pkcs11.so

will result in an
  refusing PKCS#11 add of "/nix/store/xxxx=-opensc-xx/lib/opensc-pkcs11.so"

To work around this issue, allow the user to explicitly tell what
nix packages ssh-agent should whitelist through the NixOS module system.

Example usage:

environment.systemPackages = [ pkgs.opensc pkgs.yubico-piv-tool ];
programs.ssh.agentPkcs11Whitelist = [ pkgs.opensc pkgs.yubico-piv-tool ];

Add pkcs11 provider to ssh-agent
$ ssh-add -s /run/current-system/sw/lib/opensc-pkcs11.so

Add pkcs11 provider to ssh-agent
$ ssh-add -s /run/current-system/sw/lib/libykcs11.so

Remove pkc11 provider from ssh-agent
$ ssh-add -e /run/current/system/sw/lib/libycks11.so
---
 nixos/modules/programs/ssh.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index cc398174e6ce..b473724d9f66 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -84,6 +84,21 @@ in
         '';
       };
 
+
+      agentPkcs11Whitelist = mkOption {
+        type = types.listOf types.package;
+        default = [];
+        description = ''
+          List of whitelisted packages from which pkcs11 modules may be loaded with
+          the <command>ssh-add -s [path]</command> and <command>ssh-add -e [path]</command> commands.
+
+          Example usage
+        '';
+        example = literalExample ''
+          [ pkgs.opensc pkgs.yubico-piv-tool ]
+        '';
+      };
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
@@ -204,7 +219,6 @@ in
     environment.etc."ssh/ssh_config".text =
       ''
         AddressFamily ${if config.networking.enableIPv6 then "any" else "inet"}
-
         ${optionalString cfg.setXAuthLocation ''
           XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
         ''}
@@ -228,6 +242,7 @@ in
             ExecStart =
                 "${cfg.package}/bin/ssh-agent " +
                 optionalString (cfg.agentTimeout != null) ("-t ${cfg.agentTimeout} ") +
+                optionalString (cfg.agentPkcs11Whitelist != []) "-P ${concatStringsSep "," (map (x: x + "/*") cfg.agentPkcs11Whitelist)} " + 
                 "-a %t/ssh-agent";
             StandardOutput = "null";
             Type = "forking";

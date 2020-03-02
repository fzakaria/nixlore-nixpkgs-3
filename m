From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sshd: disable openFirewall by default
Date: Mon, 02 Mar 2020 07:30:58 +0000
Message-ID: <81490.patch.f5b1a9994b05@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490/commits/f5b1a9994b059fcdc6e338c0675e622b615de19d
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/installation-device.nix | 1 +
 nixos/modules/profiles/macos-builder.nix       | 1 +
 nixos/modules/services/networking/ssh/sshd.nix | 6 ++++--
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 7e22d4b6b684..b98982372446 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -75,6 +75,7 @@ with lib;
     # mounting the storage in a different system.
     services.openssh = {
       enable = true;
+      openFirewall = true;
       settings.PermitRootLogin = "yes";
     };
 
diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index bf8414e1e108..73bacba5853f 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -131,6 +131,7 @@ in
 
       openssh = {
         enable = true;
+        openFirewall = true;
 
         authorizedKeysFiles = [ "${keysDirectory}/%u_${keyType}.pub" ];
       };
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 0d127a6544c0..450eccad3b86 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -220,8 +220,8 @@ in
       };
 
       openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
+        type = lib.types.nullOr lib.types.bool;
+        default = null;
         description = ''
           Whether to automatically open the specified ports in the firewall.
         '';
@@ -712,6 +712,8 @@ in
 
     assertions = [{ assertion = if cfg.settings.X11Forwarding then cfgc.setXAuthLocation else true;
                     message = "cannot enable X11 forwarding without setting xauth location";}
+                  { assertion = (cfg.openFirewall != null);
+                    message = "set openssh.openFirewall deciding if the port should be opened for all interfaces"; }
                   { assertion = (builtins.match "(.*\n)?(\t )*[Kk][Ee][Rr][Bb][Ee][Rr][Oo][Ss][Aa][Uu][Tt][Hh][Ee][Nn][Tt][Ii][Cc][Aa][Tt][Ii][Oo][Nn][ |\t|=|\"]+yes.*" "${configFile}\n${cfg.extraConfig}") != null -> cfgc.package.withKerberos;
                     message = "cannot enable Kerberos authentication without using a package with Kerberos support";}
                   { assertion = (builtins.match "(.*\n)?(\t )*[Gg][Ss][Ss][Aa][Pp][Ii][Aa][Uu][Tt][Hh][Ee][Nn][Tt][Ii][Cc][Aa][Tt][Ii][Oo][Nn][ |\t|=|\"]+yes.*" "${configFile}\n${cfg.extraConfig}") != null -> cfgc.package.withKerberos;

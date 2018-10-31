From: "hyperfekt" <adni.online@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: add defaults option
Date: Wed, 31 Oct 2018 08:12:19 +0000
Message-ID: <49506.patch.769f80eddd8e@nixpkgs.nixlore.dev>
In-Reply-To: <49506@nixpkgs.nixlore.dev>
References: <49506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49506/commits/769f80eddd8e8cf50961155016a36a3b184e14d8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing all PAM configuration files derived from the default in pam.nix was impossible from outside the module.
---
 nixos/modules/security/pam.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 206b529ed680..675932d96202 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -426,6 +426,11 @@ let
               "session optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start"}
           ${optionalString (config.virtualisation.lxc.lxcfs.enable)
                "session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all"}
+
+          ${optionalString (config.security.pam.defaults != null) ''
+            # Lines appended via security.pam.defaults.
+            ${config.security.pam.defaults}
+          ''}
         '');
     };
 
@@ -635,6 +640,12 @@ in
       description = "Message of the day shown to users when they log in.";
     };
 
+    security.pam.defaults = mkOption {
+      default = null;
+      type = types.nullOr types.lines;
+      description = "Lines to append to the default PAM configuration file.";
+    };
+
   };
 
 

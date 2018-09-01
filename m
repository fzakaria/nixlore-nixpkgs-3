From: "Amanda Cameron" <amandac@athens.lan>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: Include the "cue" option to the pam_u2f.so invocation.
Date: Sat, 01 Sep 2018 14:49:01 +0000
Message-ID: <45905.patch.8e24f4089d9a@nixpkgs.nixlore.dev>
In-Reply-To: <45905@nixpkgs.nixlore.dev>
References: <45905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45905/commits/8e24f4089d9adddda1c7eaa6fb04dc0b789c63f9
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it much clearer to the user what's happening, and that they
need to touch the u2f token.
---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index bef10b4fe614..9a34478f4d6a 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -291,7 +291,7 @@ let
           ${optionalString cfg.fprintAuth
               "auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so"}
           ${optionalString cfg.u2fAuth
-              "auth sufficient ${pkgs.pam_u2f}/lib/security/pam_u2f.so"}
+              "auth sufficient ${pkgs.pam_u2f}/lib/security/pam_u2f.so cue"}
           ${optionalString cfg.usbAuth
               "auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so"}
           ${let oath = config.security.pam.oath; in optionalString cfg.oathAuth

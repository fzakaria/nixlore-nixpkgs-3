From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: add pam_nologin.so by default
Date: Tue, 15 Jan 2019 14:56:35 +0000
Message-ID: <53989.patch.5712fdaecc10@nixpkgs.nixlore.dev>
In-Reply-To: <53989@nixpkgs.nixlore.dev>
References: <53989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53989/commits/5712fdaecc102c0715e493246bc401a072a699bc
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some NixOS services already override the default PAM config and add
pam_nologin.so. This change adds it to the default config, so that it
applies to services like sshd and login too. (It also applies to things
like sudo, which might be surprising, but I'm having a hard time
justifying "forking" the default config for sshd etc. just because of
this.)

pam_nologin.so prevents non-root user login if the file /etc/nologin or
/run/nologin exists. (The file can also contain a message that will be
shown to the user before getting access denied.)
---
 nixos/modules/security/pam.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index b1a0eff98c20..ff0fd195ee4c 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -308,6 +308,7 @@ let
           ''}
 
           # Authentication management.
+          auth requisite pam_nologin.so
           ${optionalString cfg.googleOsLoginAuthentication
               "auth [success=done perm_denied=bad default=ignore] ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so"}
           ${optionalString cfg.rootOK

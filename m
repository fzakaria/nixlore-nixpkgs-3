From: "Scott Dier" <scott@dier.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/security: Allow configuration of pam for duosec.
Date: Thu, 14 Feb 2019 23:15:33 +0000
Message-ID: <55792.patch.4e9ac79ef53a@nixpkgs.nixlore.dev>
In-Reply-To: <55792@nixpkgs.nixlore.dev>
References: <55792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55792/commits/4e9ac79ef53a2da40a3a30c956925d25061d5cd0
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/duosec.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
index df6108dede7c..630a10282719 100644
--- a/nixos/modules/security/duosec.nix
+++ b/nixos/modules/security/duosec.nix
@@ -180,12 +180,6 @@ in
   };
 
   config = mkIf (cfg.ssh.enable || cfg.pam.enable) {
-    assertions =
-      [ { assertion = !cfg.pam.enable;
-          message   = "PAM support is currently not implemented.";
-        }
-      ];
-
      environment.systemPackages = [ pkgs.duo-unix ];
 
      security.wrappers.login_duo.source = "${pkgs.duo-unix.out}/bin/login_duo";

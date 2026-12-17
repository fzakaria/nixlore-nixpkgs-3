From: "Gabor Nagy" <Aigeruth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: fix backup permissions
Date: Thu, 17 Dec 2026 12:45:25 +0000
Message-ID: <603753.patch.27f1c079e2e8@nixpkgs.nixlore.dev>
In-Reply-To: <603753@nixpkgs.nixlore.dev>
References: <603753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603753/commits/27f1c079e2e8d2aad5d7e26008bcd99af0450aaa
X-GitHub-Login: Aigeruth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the umask being set, the backed up files have 0644 permissions,
meaning they're world readable.
---
 nixos/modules/services/security/vaultwarden/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 34a577f54b47..1a2a670f9bd4 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -337,6 +337,7 @@ in
           Type = "oneshot";
           User = lib.mkDefault user;
           Group = lib.mkDefault group;
+          UMask = "0077";
           ExecStart = "${pkgs.bash}/bin/bash ${./backup.sh}";
         };
         wantedBy = [ "multi-user.target" ];

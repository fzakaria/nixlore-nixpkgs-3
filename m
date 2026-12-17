From: "Gabor Nagy" <Aigeruth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: fix backup permissions
Date: Thu, 17 Dec 2026 19:00:58 +0000
Message-ID: <603887.patch.2069915cfde2@nixpkgs.nixlore.dev>
In-Reply-To: <603887@nixpkgs.nixlore.dev>
References: <603887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603887/commits/2069915cfde2257bbf919f7ea8581bb750147129
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the umask being set, the backed up files have 0644 permissions,
meaning they're world readable.

(cherry picked from commit 27f1c079e2e8d2aad5d7e26008bcd99af0450aaa)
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

From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/slim: save some closure space by using the default theme when using autologin
Date: Mon, 09 Dec 2019 18:38:44 +0000
Message-ID: <75389.patch.d0d47d03e99c@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389/commits/d0d47d03e99c0eadadcaca868b052cc2203652ad
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/slim.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/slim.nix b/nixos/modules/services/x11/display-managers/slim.nix
index 3883af451245..0c962621c405 100644
--- a/nixos/modules/services/x11/display-managers/slim.nix
+++ b/nixos/modules/services/x11/display-managers/slim.nix
@@ -131,6 +131,9 @@ in
 
     environment.etc."slim.conf".source = slimConfig;
 
+    # Use the default theme when using autologin to save space.
+    services.xserver.displayManager.slim.theme = mkIf cfg.autoLogin null;
+
     services.xserver.displayManager.job.execCmd = "exec ${pkgs.slim-ng}/bin/slim -n -s";
 
     # Allow null passwords so that the user can login as root on the

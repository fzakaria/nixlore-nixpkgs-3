From: "Jeff Slight" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] gitlab: add openssh dependency to gitaly
Date: Tue, 26 Mar 2019 21:55:48 +0000
Message-ID: <58410.patch.c4042a85abe9@nixpkgs.nixlore.dev>
In-Reply-To: <58410@nixpkgs.nixlore.dev>
References: <58410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58410/commits/c4042a85abe928dd9b39ec97fbda71db60d73b9d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 059e5e0ba01d720cadd6678230c13a47f438e4ad)
---
 nixos/modules/services/misc/gitlab.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 25a3b581f083..095809d4c741 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -511,7 +511,12 @@ in {
     systemd.services.gitaly = {
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      path = with pkgs; [ gitAndTools.git cfg.packages.gitaly.rubyEnv cfg.packages.gitaly.rubyEnv.wrappedRuby ];
+      path = with pkgs; [
+        openssh
+        gitAndTools.git
+        cfg.packages.gitaly.rubyEnv
+        cfg.packages.gitaly.rubyEnv.wrappedRuby
+      ];
       serviceConfig = {
         Type = "simple";
         User = cfg.user;

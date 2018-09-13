From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make unclutter-xfixes systemd user unit enabled when module is
Date: Thu, 13 Sep 2018 08:23:44 +0000
Message-ID: <46596.patch.2178f3b328b1@nixpkgs.nixlore.dev>
In-Reply-To: <46596@nixpkgs.nixlore.dev>
References: <46596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46596/commits/2178f3b328b1d65888353309a228f645c1baf129
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/unclutter-xfixes.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/unclutter-xfixes.nix b/nixos/modules/services/x11/unclutter-xfixes.nix
index 71262431b685..2ad70bd5c53c 100644
--- a/nixos/modules/services/x11/unclutter-xfixes.nix
+++ b/nixos/modules/services/x11/unclutter-xfixes.nix
@@ -42,6 +42,7 @@ in {
 
   config = mkIf cfg.enable {
     systemd.user.services.unclutter-xfixes = {
+      enable = true;
       description = "unclutter-xfixes";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];

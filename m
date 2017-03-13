From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unclutter-xfixes.service: wantedBy default.target:
Date: Mon, 13 Mar 2017 13:20:55 +0000
Message-ID: <23841.patch.7d6a1f646c5c@nixpkgs.nixlore.dev>
In-Reply-To: <23841@nixpkgs.nixlore.dev>
References: <23841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23841/commits/7d6a1f646c5c657d4a509641511ad7023948e0ec
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

graphical.target doesn't start it.
fixes https://github.com/NixOS/nixpkgs/issues/23491
---
 nixos/modules/services/x11/unclutter-xfixes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/unclutter-xfixes.nix b/nixos/modules/services/x11/unclutter-xfixes.nix
index bd02c5ed9895..c12e313dd3cc 100644
--- a/nixos/modules/services/x11/unclutter-xfixes.nix
+++ b/nixos/modules/services/x11/unclutter-xfixes.nix
@@ -44,7 +44,7 @@ in {
   config = mkIf cfg.enable {
     systemd.user.services.unclutter-xfixes = {
       description = "unclutter-xfixes";
-      wantedBy = [ "graphical.target" ];
+      wantedBy = [ "default.target" ];
       serviceConfig.ExecStart = ''
         ${cfg.package}/bin/unclutter \
           --timeout ${toString cfg.timeout} \

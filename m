From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redlib: start service with multi-user.target
Date: Tue, 22 Dec 2026 20:20:16 +0000
Message-ID: <606114.patch.0704908ac1f4@nixpkgs.nixlore.dev>
In-Reply-To: <606114@nixpkgs.nixlore.dev>
References: <606114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606114/commits/0704908ac1f47ced64016192909d6cf66c268b6a
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redlib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
index e5e00adfd6f5..10c0e395e6e6 100644
--- a/nixos/modules/services/misc/redlib.nix
+++ b/nixos/modules/services/misc/redlib.nix
@@ -91,7 +91,7 @@ in
   config = mkIf cfg.enable {
     systemd.packages = [ cfg.package ];
     systemd.services.redlib = {
-      wantedBy = [ "default.target" ];
+      wantedBy = [ "multi-user.target" ];
       environment = mapAttrs (_: v: if isBool v then boolToString' v else toString v) cfg.settings;
       serviceConfig = {
         # Hardening

From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/byedpi: start service with multi-user.target
Date: Tue, 22 Dec 2026 19:24:21 +0000
Message-ID: <606080.patch.ab46b1661195@nixpkgs.nixlore.dev>
In-Reply-To: <606080@nixpkgs.nixlore.dev>
References: <606080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606080/commits/ab46b166119587fd498f7e7cae16b01cff80151a
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/byedpi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/byedpi.nix b/nixos/modules/services/networking/byedpi.nix
index 92aed5643dfd..7aff2600595e 100644
--- a/nixos/modules/services/networking/byedpi.nix
+++ b/nixos/modules/services/networking/byedpi.nix
@@ -31,7 +31,7 @@ in
   config = lib.mkIf cfg.enable {
     systemd.services.byedpi = {
       description = "ByeDPI";
-      wantedBy = [ "default.target" ];
+      wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
       after = [
         "network-online.target"

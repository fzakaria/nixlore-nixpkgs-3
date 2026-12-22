From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ananicy: start ananicy-cpp with multi-user.target
Date: Tue, 22 Dec 2026 19:42:43 +0000
Message-ID: <606091.patch.07832f004a7c@nixpkgs.nixlore.dev>
In-Reply-To: <606091@nixpkgs.nixlore.dev>
References: <606091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606091/commits/07832f004a7cde1634f6daa051df5fc15eb76ea6
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ananicy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
index 1a676228f56f..2811c72a0951 100644
--- a/nixos/modules/services/misc/ananicy.nix
+++ b/nixos/modules/services/misc/ananicy.nix
@@ -152,7 +152,7 @@ in
     systemd = {
       packages = [ cfg.package ];
       services.ananicy-cpp = {
-        wantedBy = [ "default.target" ];
+        wantedBy = [ "multi-user.target" ];
         serviceConfig.Delegate = "yes";
       };
     };

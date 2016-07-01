From: "Parnell Springmeyer" <parnell@digitalmentat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/78] Qualify with lib
Date: Fri, 01 Jul 2016 19:36:28 +0000
Message-ID: <16654.patch.0707a3eaa2ce@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654/commits/0707a3eaa2ce33e8f490fff474c168a33dc1b5f5
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index fa3712837068..b71e3d219855 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -77,7 +77,7 @@ in
 
   options = {
     security.setuidPrograms = lib.mkOption {
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       default = [];
       example = ["passwd"];
       description = ''

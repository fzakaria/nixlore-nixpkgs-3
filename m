From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos copySystemConfiguration: enable by default
Date: Wed, 13 Jul 2016 14:41:48 +0000
Message-ID: <16922.patch.3fa7a9e06843@nixpkgs.nixlore.dev>
In-Reply-To: <16922@nixpkgs.nixlore.dev>
References: <16922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16922/commits/3fa7a9e06843cce21d704a822437578e738f6d2d
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 2d1b0ffb54ce..0763282534ec 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -175,7 +175,7 @@ in
 
     system.copySystemConfiguration = mkOption {
       type = types.bool;
-      default = false;
+      default = true;
       description = ''
         If enabled, copies the NixOS configuration file
         (usually <filename>/etc/nixos/configuration.nix</filename>)

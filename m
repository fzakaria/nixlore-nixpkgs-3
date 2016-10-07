From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] nixos/quicktun: remove obsolete enable option
Date: Fri, 07 Oct 2016 08:54:17 +0000
Message-ID: <19319.patch.2305c7c1cbd6@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/2305c7c1cbd6ba760a07e6de70121ae0ab5a48e9
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/quicktun.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/quicktun.nix b/nixos/modules/services/networking/quicktun.nix
index 61cf990cbe51..5bcf923f909c 100644
--- a/nixos/modules/services/networking/quicktun.nix
+++ b/nixos/modules/services/networking/quicktun.nix
@@ -16,8 +16,6 @@ with lib;
       description = "QuickTun tunnels";
       type = types.attrsOf (types.submodule {
         options = {
-          #enable = mkEnable "QuickTun";
-
           tunMode = mkOption {
             type = types.int;
             default = 0;

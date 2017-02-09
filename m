From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] Firewall: string -> str
Date: Thu, 09 Feb 2017 09:59:16 +0000
Message-ID: <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
In-Reply-To: <22586@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586/commits/72c75e795ac86333d9aadcd8ba934bfc06cfe08e
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 83c0a08c7ef0..e24c1118dca8 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -514,7 +514,7 @@ in
     networking.firewall.extraAllowed = mkOption {
       type = types.listOf (types.submodule { options = {
         sourceAddress = mkOption {
-          type = types.nullOr types.string;
+          type = types.nullOr types.str;
           default = null;
           example = "198.51.100.0";
           description =
@@ -527,7 +527,7 @@ in
             '';
         };
         destAddress = mkOption {
-          type = types.nullOr types.string;
+          type = types.nullOr types.str;
           default = null;
           example = "198.51.100.0";
           description =
@@ -545,7 +545,7 @@ in
           description = "Protocol used.";
         };
         sport = mkOption {
-          type = types.nullOr types.string;
+          type = types.nullOr types.str;
           default = null;
           example = "32219";
           description =
@@ -556,7 +556,7 @@ in
             '';
         };
         dport = mkOption {
-          type = types.nullOr types.string;
+          type = types.nullOr types.str;
           default = null;
           example = "22";
           description =

From: "Vladimir Still" <xstill@mail.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpnc: Fix building of system config.
Date: Sun, 31 Aug 2014 19:40:44 +0000
Message-ID: <3909.patch.5588ad472b2c@nixpkgs.nixlore.dev>
In-Reply-To: <3909@nixpkgs.nixlore.dev>
References: <3909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3909/commits/5588ad472b2ce83ba6f0854b1a6491569ec51509
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/vpnc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/vpnc.nix b/nixos/modules/config/vpnc.nix
index e79e4d1c20f8..68d755232ebe 100644
--- a/nixos/modules/config/vpnc.nix
+++ b/nixos/modules/config/vpnc.nix
@@ -16,7 +16,7 @@ in
     networking.vpnc = {
       services = mkOption {
        type = types.attrsOf types.str;
-       default = [];
+       default = {};
        example = {
          test = 
           ''

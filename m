From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/sssd: drop assertion
Date: Tue, 05 May 2020 22:35:53 +0000
Message-ID: <87016.patch.0f6f544aafae@nixpkgs.nixlore.dev>
In-Reply-To: <87016@nixpkgs.nixlore.dev>
References: <87016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87016/commits/0f6f544aafae42f4dcba7284a8dc4b61bb8fbb22
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now already triggered by the nsswitch module, as we set
system.nssModules.
---
 nixos/modules/services/misc/sssd.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index fbee02b8e244..b9b1b13d7f94 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -42,11 +42,6 @@ in {
   };
   config = mkMerge [
     (mkIf cfg.enable {
-      assertions = singleton {
-        assertion = nscd.enable;
-        message = "nscd must be enabled through `services.nscd.enable` for SSSD to work.";
-      };
-
       systemd.services.sssd = {
         description = "System Security Services Daemon";
         wantedBy    = [ "multi-user.target" ];

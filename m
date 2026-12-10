From: "Leonard Hecker" <leonard@hecker.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/firewalld: Fix zones not allowing for target=default
Date: Thu, 10 Dec 2026 15:56:46 +0000
Message-ID: <600389.patch.05b2dffbc043@nixpkgs.nixlore.dev>
In-Reply-To: <600389@nixpkgs.nixlore.dev>
References: <600389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600389/commits/05b2dffbc0434f70f025e751062fbcff53fc7304
X-GitHub-Login: lhecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210155646.ZCfIpBuRXHD9iJVRev7ZQx05ubw4e8Z6_paoRz94fx0@z>

---
 nixos/modules/services/networking/firewalld/zone.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
index a38c1d934b81..055577085d87 100644
--- a/nixos/modules/services/networking/firewalld/zone.nix
+++ b/nixos/modules/services/networking/firewalld/zone.nix
@@ -93,13 +93,13 @@ in
           default = null;
         };
         target = mkOption {
-          type = enum [
+          type = nullOr (enum [
             "ACCEPT"
             "%%REJECT%%"
             "DROP"
-          ];
-          description = "Action for packets that doesn't match any rules.";
-          default = "%%REJECT%%";
+          ]);
+          description = "Action for packets that doesn't match any rules. If null, ICMP are accepted and all other packets are rejected (default behavior).";
+          default = null;
         };
         ingressPriority = mkOption {
           type = nullOr ints.s16;
@@ -235,6 +235,7 @@ in
         forward = true;
       };
       block = {
+        target = "%%REJECT%%";
         forward = true;
       };
       trusted = {

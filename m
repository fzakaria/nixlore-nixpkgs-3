From: "Leonard Hecker" <leonard@hecker.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Guard by stateVersion
Date: Thu, 10 Dec 2026 15:56:48 +0000
Message-ID: <600389.patch.74476ded991a@nixpkgs.nixlore.dev>
In-Reply-To: <600389@nixpkgs.nixlore.dev>
References: <600389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600389/commits/74476ded991ac195fddaa5847432035e0621cd8c
X-GitHub-Login: lhecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewalld/zone.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
index 1f6f5b765d0f..41b68b922f8e 100644
--- a/nixos/modules/services/networking/firewalld/zone.nix
+++ b/nixos/modules/services/networking/firewalld/zone.nix
@@ -98,8 +98,9 @@ in
             "%%REJECT%%"
             "DROP"
           ]);
-          description = "Action for packets that doesn't match any rules. If null, ICMP packets are accepted and others are rejected.";
-          default = null;
+          description = "Action for packets that don't match any rules. If null, ICMP packets are accepted and others are rejected.";
+          default = if lib.versionOlder config.system.stateVersion "27.05" then "%%REJECT%%" else null;
+          defaultText = lib.literalExpression ''if lib.versionOlder config.system.stateVersion "27.05" then "%%REJECT%%" else null'';
         };
         ingressPriority = mkOption {
           type = nullOr ints.s16;

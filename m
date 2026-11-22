From: "Daaboulex" <39669593+Daaboulex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] nixos/ananicy: default to ananicy-cpp and ananicy-rules-cachyos
Date: Sun, 22 Nov 2026 08:01:35 +0000
Message-ID: <591631.patch.b56365c976a1@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/b56365c976a1337e4ef286e2f68e2c4a1226c2c0
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that there are some failed references for `pkgs.ananicy` because it was removed.
So enabling the module without setting them fails to evaluate.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/misc/ananicy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
index 0878fa2bfd41..0909f582d146 100644
--- a/nixos/modules/services/misc/ananicy.nix
+++ b/nixos/modules/services/misc/ananicy.nix
@@ -24,9 +24,9 @@ in
   options.services.ananicy = {
     enable = lib.mkEnableOption "Ananicy, an auto nice daemon";
 
-    package = lib.mkPackageOption pkgs "ananicy" { example = "ananicy-cpp"; };
+    package = lib.mkPackageOption pkgs "ananicy-cpp" { };
 
-    rulesProvider = lib.mkPackageOption pkgs "ananicy" { example = "ananicy-cpp"; } // {
+    rulesProvider = lib.mkPackageOption pkgs "ananicy-rules-cachyos" { } // {
       description = ''
         Which package to copy default rules,types,cgroups from.
       '';

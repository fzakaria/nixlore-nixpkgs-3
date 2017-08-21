From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hail: Expand NixOS module description
Date: Mon, 21 Aug 2017 14:30:07 +0000
Message-ID: <28442.patch.036fc8cf8344@nixpkgs.nixlore.dev>
In-Reply-To: <28442@nixpkgs.nixlore.dev>
References: <28442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28442/commits/036fc8cf8344f6fbbe6bbf241302c566acf397a1
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/continuous-integration/hail.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/hail.nix b/nixos/modules/services/continuous-integration/hail.nix
index 761442127fbb..5d0c3f7b4ab3 100644
--- a/nixos/modules/services/continuous-integration/hail.nix
+++ b/nixos/modules/services/continuous-integration/hail.nix
@@ -13,7 +13,10 @@ in {
     enable = mkOption {
       type = types.bool;
       default = false;
-      description = "Enable Hail Auto Update Service.";
+      description = ''
+        Enables the Hail Auto Update Service. Hail can automatically deploy artifacts
+        built by a Hydra Continous Integration server. A common use case is to provide
+        continous deployment for single services or a full NixOS configuration.'';
     };
     profile = mkOption {
       type = types.str;

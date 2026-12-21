From: "Daniel Lazaro" <git@dlazaro.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] terraform-providers.trozz_pocketid: remove
Date: Mon, 21 Dec 2026 18:43:55 +0000
Message-ID: <605649.patch.ac7eaa8c7cd6@nixpkgs.nixlore.dev>
In-Reply-To: <605649@nixpkgs.nixlore.dev>
References: <605649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605649/commits/ac7eaa8c7cd6a3680c79c07455723f8d332143c5
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221184355.-nVXUjn4fAlUHeiHgEXr93La7mMXF90XfS0Ln9UczKo@z>

Replaced by terraform-providers.pocket-id_pocketid. The old attribute
now throws an error pointing to the new one.

https://github.com/pocket-id/terraform-provider-pocketid/commit/3549ed65f8d690af00045881b43025dbfd3458ff
---
 .../networking/cluster/terraform-providers/default.nix   | 1 +
 .../cluster/terraform-providers/providers.json           | 9 ---------
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index f6806831c69d..385170e63b8d 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -141,6 +141,7 @@ let
       argocd = removed "argocd" "2025/12. Try argoproj-labs_argocd instead.";
       oboukili_argocd = removed "oboukili_argocd" "2025/12. Try argoproj-labs_argocd instead.";
       denoland_deno = removed "denoland_deno" "2026/11";
+      trozz_pocketid = removed "trozz_pocketid" "2026/12. Try pocket-id_pocketid instead.";
       cloudfoundry-community_cloudfoundry = archived "cloudfoundry-community_cloudfoundry" "2026/07";
       cullenmcdermott_porkbun = archived "cullenmcdermott_porkbun" "2025/11";
       determinatesystems_hydra = archived "determinatesystems_hydra" "2026/05";
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 691f8df8e308..3e3c9c63f2bc 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -1416,15 +1416,6 @@
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-6ivj3olSo9t75jVnow2GvzVGE5JeVtTjWxYDirvSyFc="
   },
-  "trozz_pocketid": {
-    "hash": "sha256-JZAUncvrj42sArGYQP2CSGxU48IBIsrgbzTl8BbrqB4=",
-    "homepage": "https://registry.terraform.io/providers/Trozz/pocketid",
-    "owner": "Trozz",
-    "repo": "terraform-provider-pocketid",
-    "rev": "v2.5.0",
-    "spdx": "MIT",
-    "vendorHash": "sha256-Xro8lh5wNsAyYQrM8zIbzcPPTIGE1x99jA3ZMXZXwyk="
-  },
   "turbot_turbot": {
     "hash": "sha256-JozO/SYYGTivt/l3nfAygBuyvHwbbRyrgh6dE62wXiM=",
     "homepage": "https://registry.terraform.io/providers/turbot/turbot",

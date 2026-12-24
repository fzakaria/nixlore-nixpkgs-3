From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] qui: drop the main.PolarOrgID ldflag
Date: Thu, 24 Dec 2026 09:40:55 +0000
Message-ID: <606832.patch.52f1f567fbe3@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/52f1f567fbe33f3c7b80099af687b25a2eb32676
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094055.RiHVA_V2OLcPL2O-3nBEtN1-EVZl_l8WKKscSdBRkhM@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 1db3166974947b359afc441df162e6df9df0f336)
---
 pkgs/by-name/qu/qui/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 2ccafab6211f..18851f59421b 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -69,7 +69,6 @@ buildGo127Module (finalAttrs: {
 
   ldflags = [
     "-X github.com/autobrr/qui/internal/buildinfo.Version=${finalAttrs.version}"
-    "-X main.PolarOrgID="
   ];
 
   checkFlags =

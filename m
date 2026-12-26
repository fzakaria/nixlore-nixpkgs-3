From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.forecast-solar: use finalAttrs
Date: Sat, 26 Dec 2026 04:08:29 +0000
Message-ID: <607499.patch.d9a038b78d2f@nixpkgs.nixlore.dev>
In-Reply-To: <607499@nixpkgs.nixlore.dev>
References: <607499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607499/commits/d9a038b78d2f41068974a9184eb18537c9cacb8d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226040829._r1rPh5Dm714eX76gbknc8JI6MGS_ZHDmghUcQXHqkI@z>

---
 .../development/python-modules/forecast-solar/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/forecast-solar/default.nix b/pkgs/development/python-modules/forecast-solar/default.nix
index 91478d807247..3ab9af7b1c87 100644
--- a/pkgs/development/python-modules/forecast-solar/default.nix
+++ b/pkgs/development/python-modules/forecast-solar/default.nix
@@ -14,7 +14,7 @@
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "forecast-solar";
   version = "6.1.0";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "forecast_solar";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-vRISC/LoP3Lv9/DcB+Unfsy6nxSoBrFjR1ZI4AqcKzc=";
   };
 
@@ -62,10 +62,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/home-assistant-libs/forecast_solar/releases/tag/v${version}";
+    changelog = "https://github.com/home-assistant-libs/forecast_solar/releases/tag/${finalAttrs.src.tag}";
     description = "Asynchronous Python client for getting forecast solar information";
     homepage = "https://github.com/home-assistant-libs/forecast_solar";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})

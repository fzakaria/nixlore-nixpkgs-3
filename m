From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/63] python3Packages.lomond: fix hash
Date: Mon, 28 Dec 2026 20:15:20 +0000
Message-ID: <608646.patch.e5ad4b222b82@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/e5ad4b222b825588527af1c2b417eb98cce464cb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201520._woi8htZNHLH9eaehO3NFb2LlgsDGJ0F9mgsDD2UaJ0@z>

---
 pkgs/development/python-modules/lomond/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lomond/default.nix b/pkgs/development/python-modules/lomond/default.nix
index 38296419e5d9..8d8591ff6859 100644
--- a/pkgs/development/python-modules/lomond/default.nix
+++ b/pkgs/development/python-modules/lomond/default.nix
@@ -13,16 +13,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "lomond";
   version = "0.3.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "wildfoundry";
-    repo = "dataplicity-${pname}";
-    rev = "b30dad3cc38d5ff210c5dd01f8c3c76aa6c616d1";
-    hash = "sha256-aD8yJZSdfQFDgiRARYTNjT2jMORRPN86R0BRVSPAzVM=";
+    repo = "dataplicity-lomond";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cRdTvYvev67wi77ZPvzOmN1kTPIt3PKwrTPzCX4UFMI=";
   };
 
   postPatch = ''
@@ -54,9 +54,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/wildfoundry/dataplicity-lomond/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Websocket Client Library";
     homepage = "https://github.com/wildfoundry/dataplicity-lomond";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ jamiemagee ];
   };
-}
+})

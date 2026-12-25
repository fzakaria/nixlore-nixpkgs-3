From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] frigate: fix compatibility with tokenizers 1.x
Date: Fri, 25 Dec 2026 17:39:19 +0000
Message-ID: <607317.patch.786d0291cc00@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/786d0291cc00eeba39a6529ce9d6168c998950f1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173919.0TAojlHQFkd0KPm48cy0j_cja-FPG0Clkn4rTGljsUQ@z>

Keep the private legacy Tokenizers override aligned with tokenizers_0.

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/fr/frigate/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index f11eeba44097..f4866be8d199 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -16,8 +16,8 @@
 let
   python3Packages = python313Packages.overrideScope (
     self: super: {
-      # transformers 4.* is not compatible with the latest tokenizers
-      tokenizers = super.tokenizers.overridePythonAttrs (
+      # Legacy consumers are not compatible with tokenizers 1.x
+      tokenizers_0 = super.tokenizers_0.overridePythonAttrs (
         oldAttrs:
         let
           version = "0.22.1";
@@ -32,7 +32,7 @@ let
         {
           inherit version src sourceRoot;
 
-          # Account for divergences with the main `tokenizers` derivation:
+          # Account for divergences with the legacy `tokenizers_0` derivation:
           postPatch = "";
           # datasets>=5 is incompatible with huggingface-hub_0
           nativeCheckInputs = builtins.filter (p: p.pname or "" != "datasets") oldAttrs.nativeCheckInputs;
@@ -60,6 +60,7 @@ let
           };
         }
       );
+      tokenizers = self.tokenizers_0;
 
       huggingface-hub = super.huggingface-hub_0;
       transformers = super.transformers_4;

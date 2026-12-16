From: "Sander Mirck" <sandermirck@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apery: fix build by using material evaluator
Date: Wed, 16 Dec 2026 18:46:35 +0000
Message-ID: <603340.patch.a9f1effb7f80@nixpkgs.nixlore.dev>
In-Reply-To: <603340@nixpkgs.nixlore.dev>
References: <603340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603340/commits/a9f1effb7f8072e944c640f4fd90ae6699aaad1b
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default kppt evaluator requires evaluation binaries from the Bitbucket submodule eval/20190617, which no longer exists (HTTP 410). Build with the upstream-supported material evaluator instead, which needs no external evaluation files.

Resolves #603268
---
 pkgs/by-name/ap/apery/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
index 0a6ea700290e..048d3a6d8ccf 100644
--- a/pkgs/by-name/ap/apery/package.nix
+++ b/pkgs/by-name/ap/apery/package.nix
@@ -16,10 +16,18 @@ rustPlatform.buildRustPackage {
     repo = "apery_rust";
     rev = "8e64bc427bff033a38f1b60b9013ad2d62f88db7";
     hash = "sha256-Y8IBZISutXNgbuc7/qhNoiwYDCP6M9ukhu48t3oZM18=";
-    # The submodule includes evaluation files for the installCheckPhase
-    fetchSubmodules = true;
   };
 
+  # The default "kppt" feature requires the evaluation binaries from the
+  # "eval/20190617" submodule, which was hosted on Bitbucket and is no longer
+  # available (HTTP 410). Build with the upstream-supported "material"
+  # evaluator instead, which needs no external evaluation files.
+  # See https://github.com/NixOS/nixpkgs/issues/603268
+  cargoBuildFlags = [
+    "--no-default-features"
+    "--features=material"
+  ];
+
   cargoHash = "sha256-xaQ83WKXKSAFRSKzaTFnM2lklGLCJG+i7wa8a+KNR/I=";
 
   checkFlags = [

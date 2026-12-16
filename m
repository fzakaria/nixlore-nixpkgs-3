From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apery: unbreak src
Date: Wed, 16 Dec 2026 19:27:20 +0000
Message-ID: <603374.patch.ad3e70f63e2e@nixpkgs.nixlore.dev>
In-Reply-To: <603374@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374/commits/ad3e70f63e2e923b684a085abae558e1070553b5
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apery/package.nix | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
index 0a6ea700290e..9a31e630bfe6 100644
--- a/pkgs/by-name/ap/apery/package.nix
+++ b/pkgs/by-name/ap/apery/package.nix
@@ -2,24 +2,45 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchzip,
   unstableGitUpdater,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "apery";
   version = "2.1.0-unstable-2024-06-23";
 
   src = fetchFromGitHub {
+    name = "source";
     owner = "HiraokaTakuya";
     # Successor of C++ implementation
     # https://github.com/HiraokaTakuya/apery/blob/d14471fc879062bfabbd181eaa91e90c7cc28a71/Readme.txt#L3-L4
     repo = "apery_rust";
     rev = "8e64bc427bff033a38f1b60b9013ad2d62f88db7";
-    hash = "sha256-Y8IBZISutXNgbuc7/qhNoiwYDCP6M9ukhu48t3oZM18=";
-    # The submodule includes evaluation files for the installCheckPhase
-    fetchSubmodules = true;
+    hash = "sha256-r1+Pjy0RtmdO6SV0gJAMCZF3tN4I9mRcgHfWyN0KWgk=";
   };
 
+  srcs = [
+    finalAttrs.src
+
+    # The bitbucket.org submodule returns HTTP 410 and is only used for installCheckPhase.
+    # Instead, an older release bundles the same eval file "20190617".
+    # Update this once upstream uses another data source for the development version.
+    # ref: https://github.com/HiraokaTakuya/apery_rust/issues/16
+    (fetchzip {
+      name = "last-release";
+      url = "https://github.com/HiraokaTakuya/apery_rust/releases/download/v2.0.0/apery_2.0.0.zip";
+      hash = "sha256-qqlKnQYE5c1LIQE6AP1ONSUjWbPzbAQFpmAscPyo6FE=";
+    })
+  ];
+
+  sourceRoot = "source";
+
+  postUnpack = ''
+    rm -rf "$sourceRoot/eval"
+    ln -sr last-release/eval "$sourceRoot/"
+  '';
+
   cargoHash = "sha256-xaQ83WKXKSAFRSKzaTFnM2lklGLCJG+i7wa8a+KNR/I=";
 
   checkFlags = [
@@ -53,4 +74,4 @@ rustPlatform.buildRustPackage {
     ];
     mainProgram = "apery";
   };
-}
+})

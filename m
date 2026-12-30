From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.qcoro: refactor
Date: Wed, 30 Dec 2026 18:38:21 +0000
Message-ID: <609529.patch.607526bfefca@nixpkgs.nixlore.dev>
In-Reply-To: <609529@nixpkgs.nixlore.dev>
References: <609529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609529/commits/607526bfefcaacf0ae3bd6bbdd0cadc78c503912
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qcoro/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qcoro/default.nix b/pkgs/development/libraries/qcoro/default.nix
index 761107d10118..beb4a16b1ad2 100644
--- a/pkgs/development/libraries/qcoro/default.nix
+++ b/pkgs/development/libraries/qcoro/default.nix
@@ -9,14 +9,16 @@
   wrapQtAppsHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qcoro";
   version = "0.12.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "danvratil";
     repo = "qcoro";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-NF+va2pS2NJt4OE+yfN/jVnfkueBdjoyg2lQJhMRWe4=";
   };
 
@@ -43,4 +45,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ smitop ];
     platforms = lib.platforms.linux;
   };
-}
+})

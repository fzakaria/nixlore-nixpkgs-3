From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] quickgui: modernize
Date: Thu, 26 Nov 2026 14:41:48 +0000
Message-ID: <593662.patch.71e18a62759a@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/71e18a62759a543d64cb391f0e851e18f2634e16
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144148.wn-0XobKY3q_bP5veaZhlmuB5DtJkrxXAB_pabDlqds@z>

---
 pkgs/by-name/qu/quickgui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quickgui/package.nix b/pkgs/by-name/qu/quickgui/package.nix
index 35239765df93..5179fccb9df0 100644
--- a/pkgs/by-name/qu/quickgui/package.nix
+++ b/pkgs/by-name/qu/quickgui/package.nix
@@ -6,13 +6,13 @@
   flutter332,
   quickemu,
 }:
-flutter332.buildFlutterApplication rec {
+flutter332.buildFlutterApplication (finalAttrs: {
   pname = "quickgui";
   version = "1.2.10";
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = "quickgui";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-M2Qy66RqsjXg7ZpHwaXCN8qXRIsisnIyaENx3KqmUfQ=";
   };
 
@@ -65,4 +65,4 @@ flutter332.buildFlutterApplication rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "quickgui";
   };
-}
+})

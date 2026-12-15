From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] ktailctl: migrate to fetchGoModules
Date: Tue, 15 Dec 2026 01:12:51 +0000
Message-ID: <602594.patch.c9422a0c9c4d@nixpkgs.nixlore.dev>
In-Reply-To: <602594@nixpkgs.nixlore.dev>
References: <602594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602594/commits/c9422a0c9c4d1a6143e59126a7e00a5200a97826
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/kt/ktailctl/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/kt/ktailctl/package.nix b/pkgs/by-name/kt/ktailctl/package.nix
index aa88c8d1218b..3d4ad6a99135 100644
--- a/pkgs/by-name/kt/ktailctl/package.nix
+++ b/pkgs/by-name/kt/ktailctl/package.nix
@@ -1,7 +1,7 @@
 {
-  buildGo127Module,
   cmake,
   fetchFromGitHub,
+  fetchGoModules,
   git,
   go_1_27,
   lib,
@@ -22,13 +22,12 @@ let
     hash = "sha256-MZlzzMy1unm3xWtkJhMBy3rE7g1dAUEBPk4CA/VpchM=";
   };
 
-  goModules =
-    (buildGo127Module {
-      pname = "ktailctl-go-wrapper";
-      inherit src version;
-      modRoot = "src/tailscale/wrapper";
-      vendorHash = "sha256-MnaVaQ2rJDH2EwiuAJms+KdMde4T/js2Q8ktvDNYExg=";
-    }).goModules;
+  goModules = fetchGoModules {
+    pname = "ktailctl-go-wrapper";
+    inherit src version;
+    modRoot = "src/tailscale/wrapper";
+    hash = "sha256-MnaVaQ2rJDH2EwiuAJms+KdMde4T/js2Q8ktvDNYExg=";
+  };
 in
 stdenv.mkDerivation {
   pname = "ktailctl";

From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktailctl: 0.22.4 -> 0.23.1
Date: Thu, 17 Dec 2026 23:33:11 +0000
Message-ID: <603996.patch.3f1ccd51ef71@nixpkgs.nixlore.dev>
In-Reply-To: <603996@nixpkgs.nixlore.dev>
References: <603996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603996/commits/3f1ccd51ef71018d86e532ddc5dab6db1af0d5ab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/f-koehler/KTailctl/compare/v0.22.4...v0.23.1

Changelog: https://github.com/f-koehler/KTailctl/releases/tag/v0.23.1
---
 pkgs/by-name/kt/ktailctl/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kt/ktailctl/package.nix b/pkgs/by-name/kt/ktailctl/package.nix
index 3d4ad6a99135..c32ac63803a6 100644
--- a/pkgs/by-name/kt/ktailctl/package.nix
+++ b/pkgs/by-name/kt/ktailctl/package.nix
@@ -13,20 +13,20 @@
 }:
 
 let
-  version = "0.22.4";
+  version = "0.23.1";
 
   src = fetchFromGitHub {
     owner = "f-koehler";
     repo = "KTailctl";
     tag = "v${version}";
-    hash = "sha256-MZlzzMy1unm3xWtkJhMBy3rE7g1dAUEBPk4CA/VpchM=";
+    hash = "sha256-kW3T8MCIYUF75zjvXF3FEH9IOL6CQF5r7UMtpqeBuR4=";
   };
 
   goModules = fetchGoModules {
     pname = "ktailctl-go-wrapper";
     inherit src version;
     modRoot = "src/tailscale/wrapper";
-    hash = "sha256-MnaVaQ2rJDH2EwiuAJms+KdMde4T/js2Q8ktvDNYExg=";
+    hash = "sha256-XfO1NUS9AIX02t+s150tHIC0N/NcOE7t4IVGmW2tdnc=";
   };
 in
 stdenv.mkDerivation {
@@ -62,6 +62,7 @@ stdenv.mkDerivation {
     knotifications
     kwindowsystem
     nlohmann_json
+    threadweaver
     qqc2-desktop-style
     qtbase
     qtdeclarative

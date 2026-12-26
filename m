From: "bloominstrong" <github@mail.bloominstrong.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn: 2.6.23 -> 2.6.24
Date: Sat, 26 Dec 2026 05:08:34 +0000
Message-ID: <607520.patch.3759aa816ac9@nixpkgs.nixlore.dev>
In-Reply-To: <607520@nixpkgs.nixlore.dev>
References: <607520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607520/commits/3759aa816ac9322f89c8bd90e99febeee669af1f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 484bd16e0975506b9d298cf20d19309953350d7d)
---
 pkgs/tools/networking/openvpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index c363f56aa737..b9ef97427022 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -29,7 +29,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvpn";
-  version = "2.6.23";
+  version = "2.6.24";
 
   env = optionalAttrs useSystemd {
     SYSTEMD_ASK_PASSWORD = "${systemd}/bin/systemd-ask-password";
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://swupdate.openvpn.net/community/releases/openvpn-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QEHHCRYr7BMlq/WqjPJ6JVzEd8Y0sV7jEEEccB/ECpY=";
+    hash = "sha256-FZvUArrB37pKr7Ahv3iL5qGLIjjRIU1g/cZxOnLPHzI=";
   };
 
   nativeBuildInputs = [

From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-whatsapp: 26.11 -> 26.12
Date: Wed, 16 Dec 2026 17:57:33 +0000
Message-ID: <603308.patch.fe78c5463680@nixpkgs.nixlore.dev>
In-Reply-To: <603308@nixpkgs.nixlore.dev>
References: <603308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603308/commits/fe78c54636808eb60e6df193ecbba9a4042e37a5
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8592b0f08a37e549237dc5c06fa03fa56a60d218)
---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index 0e8df165bfc7..6ae92a9bcf5f 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -16,20 +16,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-whatsapp";
-  version = "26.11";
-  tag = "v0.2611.0";
+  version = "26.12";
+  tag = "v0.2612.0";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "whatsapp";
     inherit (finalAttrs) tag;
-    hash = "sha256-mu2ZnyPHf5ej+lsDnxfa+kYGoBWmV1Oju0E1yLerkI8=";
+    hash = "sha256-9876F5g9mVCOjRGOjGDE73aDvyhf3BoPBFOnKpjor5M=";
   };
 
   buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional withGoolm "goolm";
+  tags = lib.optional (!withGoolm) "libolm";
 
-  vendorHash = "sha256-QRtDB7doOsmPDXX7jbzjX5Ah3ZO9Hh+r6QT8G2NI67s=";
+  vendorHash = "sha256-wKhwwUMlRWqz2snzlfqp2EwabQuus3ZhHpzIf3g2Mes=";
 
   ldflags = [
     "-s"

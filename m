From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] fail2ban-dashboard: 0.6.3 -> 0.6.5
Date: Thu, 31 Jul 2025 08:49:33 +0000
Message-ID: <429780.patch.adc71eda38af@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/adc71eda38af9c385f4de19aac23a6be39ee0881
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084933.KqN5mAv0xGh_BXEva6-H6wQQ6L2O3-6qZ_WmJo6Ol1g@z>

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/fa/fail2ban-dashboard/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
index 6b2cc4057ed8..bcb942cc5501 100644
--- a/pkgs/by-name/fa/fail2ban-dashboard/package.nix
+++ b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
-  buildGoModule,
+  buildGo125Module,
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGo125Module rec {
   pname = "fail2ban-dashboard";
-  version = "0.6.3";
+  version = "0.6.5";
 
   src = fetchFromGitHub {
     owner = "webishdev";
     repo = "fail2ban-dashboard";
     tag = "v${version}";
-    hash = "sha256-z1zsymP9HAd9q7wCdJJ0622kcGhI9FtuxovbWo7sKf8=";
+    hash = "sha256-MQ0gPdMcdPDtXMOULLZ1cU8HuDioGi47wmcZ2/iClug=";
   };
 
-  vendorHash = "sha256-puQ8BPuKzUXBDwr2qBvV2KclfxpSrtCTQSCfGaaxKqc=";
+  vendorHash = "sha256-HYCr0tZebhBE7jTB/ec1JZr4dT1WUsCjpdXN97r1Jes=";
 
   meta = {
     description = "Web based dashboard for fail2ban";

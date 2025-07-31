From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Update pkgs/by-name/fa/fail2ban-dashboard/package.nix
Date: Thu, 31 Jul 2025 08:49:37 +0000
Message-ID: <429780.patch.5aa5a7589799@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/5aa5a7589799a036ba053f0ecb5a6bbbe91317f9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084937.K5cWxrNCQxB-jaFAm197ziu7DnEqqihzJkephrb88N4@z>

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/by-name/fa/fail2ban-dashboard/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
index f3ef0319b4f3..494387877691 100644
--- a/pkgs/by-name/fa/fail2ban-dashboard/package.nix
+++ b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
@@ -18,6 +18,11 @@ buildGo125Module rec {
 
   vendorHash = "sha256-HYCr0tZebhBE7jTB/ec1JZr4dT1WUsCjpdXN97r1Jes=";
 
+  ldflags = [
+    "-s"
+    "-X main.Version=${version}"
+  ];
+
   passthru.tests.nixos = nixosTests.fail2ban-dashboard;
 
   meta = {

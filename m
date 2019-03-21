From: "Miguel Bernadin" <Miguel.Bernadin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform_0_11: 0.11.11 -> 0.11.13
Date: Thu, 21 Mar 2019 00:30:00 +0000
Message-ID: <57997.patch.f292a2d78527@nixpkgs.nixlore.dev>
In-Reply-To: <57997@nixpkgs.nixlore.dev>
References: <57997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57997/commits/f292a2d78527763985ae742ba8e67144004d84d8
X-GitHub-Login: bernadinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terraform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index bb29f234040f..fad4a1d06521 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -88,8 +88,8 @@ let
   plugins = removeAttrs terraform-providers ["override" "overrideDerivation" "recurseForDerivations"];
 in rec {
   terraform_0_11 = pluggable (generic {
-    version = "0.11.11";
-    sha256 = "1hsi5sibs0fk1620wzzxrc1gqjs6slqrjvlqcgvgg1yl22q9g7f5";
+    version = "0.11.13";
+    sha256 = "014d2ibmbp5yc1802ckdcpwqbm5v70xmjdyh5nadn02dfynaylna";
     patches = [ ./provider-path.patch ];
     passthru = { inherit plugins; };
   });

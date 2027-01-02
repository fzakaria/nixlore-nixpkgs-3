From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-snmp-exporter: modernize
Date: Sat, 02 Jan 2027 00:25:02 +0000
Message-ID: <610371.patch.943be61874bc@nixpkgs.nixlore.dev>
In-Reply-To: <610371@nixpkgs.nixlore.dev>
References: <610371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610371/commits/943be61874bce77fd4c739aba59c6f78aa1bc853
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-snmp-exporter/package.nix   | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix b/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix
index 81e931913e1b..37f041cdf025 100644
--- a/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-snmp-exporter/package.nix
@@ -6,21 +6,32 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "snmp_exporter";
   version = "0.31.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "snmp_exporter";
-    rev = "v${version}";
-    sha256 = "sha256-vpCBDfG5jzxuNUC6iwLiwnP72jLCVGAWFI9jVYbLNAM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vpCBDfG5jzxuNUC6iwLiwnP72jLCVGAWFI9jVYbLNAM=";
   };
 
   vendorHash = "sha256-pt/m/I+cW/JDnfiShYExqcWIb+kBWpxF4c0jAnTVdkY=";
 
   buildInputs = [ net-snmp ];
 
+  ldflags = [
+    "-s"
+    "-X github.com/prometheus/common/version.Branch=master"
+    "-X github.com/prometheus/common/version.BuildDate=unknown"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.Revision=${finalAttrs.src.rev}"
+    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
+    "-X github.com/prometheus/snmp_exporter/config.Version=${finalAttrs.version}"
+  ];
+
   doCheck = true;
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) snmp; };
@@ -28,9 +39,9 @@ buildGoModule rec {
   meta = {
     description = "SNMP Exporter for Prometheus";
     homepage = "https://github.com/prometheus/snmp_exporter";
+    changelog = "https://github.com/prometheus/snmp_exporter/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      Frostman
-    ];
+    maintainers = with lib.maintainers; [ Frostman ];
+    mainProgram = "snmp_exporter";
   };
-}
+})

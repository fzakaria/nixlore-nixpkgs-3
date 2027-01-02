From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-graphite-exporter: modernize
Date: Sat, 02 Jan 2027 00:03:57 +0000
Message-ID: <610365.patch.220222352f71@nixpkgs.nixlore.dev>
In-Reply-To: <610365@nixpkgs.nixlore.dev>
References: <610365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610365/commits/220222352f71dcefdfc960ac1cf9af2706558f28
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-graphite-exporter/package.nix  | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix b/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix
index 4837b6d6190a..2c33f318af4b 100644
--- a/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-graphite-exporter/package.nix
@@ -5,19 +5,30 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "graphite-exporter";
   version = "0.16.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "graphite_exporter";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Dr7I4+gQXZYKUMnf/P9DgLYRb4SRaDnvqvDwHfMpAn0=";
   };
 
   vendorHash = "sha256-f/ZJi3C11O+xAfXo544tlJcAt0MnTknuRmw01JXj82k=";
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Branch=master"
+    "-X github.com/prometheus/common/version.BuildDate=unknown"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.Revision=${finalAttrs.src.rev}"
+    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
+  ];
+
   checkFlags =
     let
       skippedTests = [
@@ -35,7 +46,9 @@ buildGoModule rec {
   meta = {
     description = "Exporter for metrics exported in the Graphite plaintext protocol";
     homepage = "https://github.com/prometheus/graphite_exporter";
+    changelog = "https://github.com/prometheus/graphite_exporter/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.misterio77 ];
+    mainProgram = "graphite_exporter";
   };
-}
+})

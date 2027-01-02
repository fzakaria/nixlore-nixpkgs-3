From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-process-exporter: modernize
Date: Sat, 02 Jan 2027 00:55:35 +0000
Message-ID: <610383.patch.224e68bad02c@nixpkgs.nixlore.dev>
In-Reply-To: <610383@nixpkgs.nixlore.dev>
References: <610383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610383/commits/224e68bad02c1f2eac3525d5aee1b47a0c27bde9
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-process-exporter/package.nix   | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-process-exporter/package.nix b/pkgs/by-name/pr/prometheus-process-exporter/package.nix
index 9f369bf394da..eb7889e8435a 100644
--- a/pkgs/by-name/pr/prometheus-process-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-process-exporter/package.nix
@@ -5,32 +5,46 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "process-exporter";
   version = "0.8.7";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ncabatoff";
     repo = "process-exporter";
-    rev = "v${version}";
-    sha256 = "sha256-dxXBhrZdYM+mH73K/cdaSmfzbzZaPJYCTzcfXGYMlyY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dxXBhrZdYM+mH73K/cdaSmfzbzZaPJYCTzcfXGYMlyY=";
   };
 
   vendorHash = "sha256-3uhwP8WgZ+zmP6Ex1xcQIj/qGoAot/YC3Vu+leMqEQ4=";
 
   postPatch = ''
-    substituteInPlace proc/read_test.go --replace /bin/cat cat
+    substituteInPlace proc/read_test.go --replace-fail /bin/cat cat
+    # Otherwise this tests fails on a kernel with CONFIG_ARM64_16K_PAGES
+    substituteInPlace proc/read_test.go --replace-fail \
+      'ResidentBytes: 0x7b1000,' \
+      'ResidentBytes: 0x7b1000 * uint64(os.Getpagesize()) / 4096,'
   '';
 
-  doCheck = true;
+  ldflags = [
+    "-s"
+    "-X github.com/prometheus/common/version.Branch=master"
+    "-X github.com/prometheus/common/version.BuildDate=1970-01-01T00:00:00Z"
+    "-X github.com/prometheus/common/version.BuildUser=goreleaser"
+    "-X github.com/prometheus/common/version.Revision=${finalAttrs.src.rev}"
+    "-X main.version=${finalAttrs.version}"
+  ];
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) process; };
 
   meta = {
     description = "Prometheus exporter that mines /proc to report on selected processes";
     homepage = "https://github.com/ncabatoff/process-exporter";
+    changelog = "https://github.com/ncabatoff/process-exporter/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ _1000101 ];
+    mainProgram = "process-exporter";
     platforms = lib.platforms.linux;
   };
-}
+})

From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/47] prometheus-tibber-exporter: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:51 +0000
Message-ID: <606552.patch.bfb42f81cb47@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/bfb42f81cb47412974ab30d5470d00ee11366ce0
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-tibber-exporter/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
index d19f68f02835..c09c6c77f2ef 100644
--- a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
 
   # do not use real BuildDate, but fixed imaginary (commit date) for binary reproducibility
   preBuild = ''
-    ldflags+=" -X github.com/prometheus/common/version.BuildDate=$(cat BUILD_COMMIT_DATE)"
+    ldflags+=("-X github.com/prometheus/common/version.BuildDate=$(cat BUILD_COMMIT_DATE)")
   '';
 
   ldflags = [
@@ -53,6 +53,8 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/tibber-exporter";
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/terjesannum/tibber-exporter/releases/tag/tibber-exporter-${finalAttrs.version}";
     homepage = "https://github.com/terjesannum/tibber-exporter";

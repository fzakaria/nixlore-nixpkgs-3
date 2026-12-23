From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/47] prometheus-chrony-exporter: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:50 +0000
Message-ID: <606552.patch.4804eb91751e@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/4804eb91751e53807fe9beb2d811ac8c1de0a870
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-chrony-exporter/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
index 05e537591afb..70ff4c213323 100644
--- a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
 
   # do not use real BuildDate, but fixed imaginary (commit date) for binary reproducibility
   preBuild = ''
-    ldflags+=" -X github.com/prometheus/common/version.BuildDate=$(cat BUILD_COMMIT_DATE)"
+    ldflags+=("-X github.com/prometheus/common/version.BuildDate=$(cat BUILD_COMMIT_DATE)")
   '';
 
   ldflags = [
@@ -45,6 +45,8 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/chrony_exporter";
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/superq/chrony_exporter/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/SuperQ/chrony_exporter";

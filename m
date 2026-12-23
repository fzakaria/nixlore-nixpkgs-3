From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] opentelemetry-collector: enable structuredAttrs for builder
Date: Wed, 23 Dec 2026 17:56:32 +0000
Message-ID: <606561.patch.87a1341d5fb7@nixpkgs.nixlore.dev>
In-Reply-To: <606561@nixpkgs.nixlore.dev>
References: <606561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606561/commits/87a1341d5fb705c6c8ed548f9791561fdbfc17a9
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/opentelemetry-collector/builder.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/builder.nix b/pkgs/tools/misc/opentelemetry-collector/builder.nix
index ee76a41833aa..afb97072b98e 100644
--- a/pkgs/tools/misc/opentelemetry-collector/builder.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/builder.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
 
   # Some tests download new dependencies for a modified go.mod. Nix doesn't allow network access so skipping.
   checkFlags = [
-    "-skip TestGenerateAndCompile|TestReplaceStatementsAreComplete|TestVersioning|TestRunInit"
+    "-skip=TestGenerateAndCompile|TestReplaceStatementsAreComplete|TestVersioning|TestRunInit"
   ];
 
   passthru.updateScript = ./update.sh;
@@ -38,6 +38,8 @@ buildGoModule rec {
     mv $out/bin/builder $out/bin/ocb
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OpenTelemetry Collector";
     homepage = "https://github.com/open-telemetry/opentelemetry-collector.git";

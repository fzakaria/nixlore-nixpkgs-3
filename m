From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prometheus-borgmatic-exporter: 0.6.2 -> 0.6.4
Date: Sun, 27 Dec 2026 21:09:14 +0000
Message-ID: <608222.patch.d19691564ca7@nixpkgs.nixlore.dev>
In-Reply-To: <608222@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222/commits/d19691564ca737d3a3b52037c11b2a57af5fe222
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream version of the package (0.6.2 in pyproject.toml) is lagging
behind the git tag of
[0.6.4](https://github.com/maxim-mityutko/borgmatic-exporter/releases/tag/v0.6.4).
This would usually be rejected during the build process, since we set
`dontCheckPythonMetadata = true;` in the package this passes and the
build succeedes.
---
 pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
index 8d13f77827b8..343b8b47e048 100644
--- a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prometheus-borgmatic-exporter";
-  version = "0.6.2";
+  version = "0.6.4";
   pyproject = true;
 
   # The python project is called borgmatic-exporter
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "maxim-mityutko";
     repo = "borgmatic-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ahuyb+jVraE2iqspAB6NO5iD4MVRNhs1uOEX9CUrumA=";
+    hash = "sha256-AVPMfjSM2inZ105II1bOVgknPTAV7ZFRICGtZlaJDkQ=";
   };
 
   pythonRelaxDeps = [ "prometheus-client" ];

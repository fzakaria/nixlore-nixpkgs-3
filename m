From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-borgmatic-exporter: 0.6.1 -> 0.6.2
Date: Sun, 27 Dec 2026 21:09:13 +0000
Message-ID: <608222.patch.414c57d2b64c@nixpkgs.nixlore.dev>
In-Reply-To: <608222@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222/commits/414c57d2b64c908cd42df3d3b9aedd69dd8f286e
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
index f282e95d62cd..8d13f77827b8 100644
--- a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
@@ -8,14 +8,17 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prometheus-borgmatic-exporter";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
+  # The python project is called borgmatic-exporter
+  dontCheckPythonMetadata = true;
+
   src = fetchFromGitHub {
     owner = "maxim-mityutko";
     repo = "borgmatic-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yeP/E3u0LUrqI5DmXbsai/kcrH6DS5A92J4tPNlvtUA=";
+    hash = "sha256-Ahuyb+jVraE2iqspAB6NO5iD4MVRNhs1uOEX9CUrumA=";
   };
 
   pythonRelaxDeps = [ "prometheus-client" ];

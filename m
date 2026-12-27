From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-borgmatic-exporter: 0.6.1 -> 0.6.2
Date: Sun, 27 Dec 2026 21:09:13 +0000
Message-ID: <608222.patch.dc18be642458@nixpkgs.nixlore.dev>
In-Reply-To: <608222@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222/commits/dc18be642458e41501a7b2cd6de1177a3e468d00
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
index f282e95d62cd..ac921c4d0479 100644
--- a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
@@ -7,15 +7,15 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "prometheus-borgmatic-exporter";
-  version = "0.6.1";
+  pname = "borgmatic-exporter";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maxim-mityutko";
     repo = "borgmatic-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yeP/E3u0LUrqI5DmXbsai/kcrH6DS5A92J4tPNlvtUA=";
+    hash = "sha256-AVPMfjSM2inZ105II1bOVgknPTAV7ZFRICGtZlaJDkQ=";
   };
 
   pythonRelaxDeps = [ "prometheus-client" ];

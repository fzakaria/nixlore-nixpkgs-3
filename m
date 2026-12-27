From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prometheus-borgmatic-exporter: 0.6.1 -> 0.6.2
Date: Sun, 27 Dec 2026 21:09:13 +0000
Message-ID: <608222.patch.797236e2b0d1@nixpkgs.nixlore.dev>
In-Reply-To: <608222@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222/commits/797236e2b0d1709bd8da9853628898f7725dc4a4
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [this
commit](https://github.com/NixOS/nixpkgs/commit/657d4d59f36369f8ffb9ee95b44796e5033bed97)
the pname is checked against the name in the pyproject.toml which does
not match (`prometheus-borgmatic-exporter` != `borgmatic-exporter`),
thus we disable the checking of the metadata inspired by #607351.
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

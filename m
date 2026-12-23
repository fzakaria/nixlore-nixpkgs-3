From: "Casper Van Gheluwe" <casper.vangheluwe@imec.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apm-cli: 0.38.0 -> 1.0.0
Date: Wed, 23 Dec 2026 12:51:39 +0000
Message-ID: <606399.patch.939bf8c1325e@nixpkgs.nixlore.dev>
In-Reply-To: <606399@nixpkgs.nixlore.dev>
References: <606399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606399/commits/939bf8c1325eda01aa6e347706f544865bd51ca9
X-GitHub-Login: vghelu49
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/microsoft/apm/blob/v1.0.0/CHANGELOG.md
---
 pkgs/by-name/ap/apm-cli/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
index dc905d30a1af..f7254f4b9660 100644
--- a/pkgs/by-name/ap/apm-cli/package.nix
+++ b/pkgs/by-name/ap/apm-cli/package.nix
@@ -7,17 +7,20 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "apm-cli";
-  version = "0.38.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "apm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3rMTcqLq/mjOaXUS4/9LRI1vvoi3ad8gIMyCZmGOCPg=";
+    hash = "sha256-C0sIaykBkCGq0vOxrLmvyXYQr+WkWbUtSxzlqji5rAU=";
   };
 
   pythonRelaxDeps = [
+    "filelock"
+    "tomlkit"
+    "truststore"
     "websockets"
   ];
 

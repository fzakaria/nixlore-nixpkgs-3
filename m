From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-cli: 1.0.0 -> 1.0.1
Date: Mon, 14 Dec 2026 22:11:05 +0000
Message-ID: <602514.patch.0fc214d5fefa@nixpkgs.nixlore.dev>
In-Reply-To: <602514@nixpkgs.nixlore.dev>
References: <602514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602514/commits/0fc214d5fefa1d6ae93b90fc901d6db4be630d5f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/home-assistant-cli/compare/1.0.0...1.0.1

Changelog: https://github.com/home-assistant-ecosystem/home-assistant-cli/releases/tag/1.0.1
(cherry picked from commit a73f7cc5283d6f65dacffd708dc3bfb65edea045)
---
 pkgs/by-name/ho/home-assistant-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/home-assistant-cli/package.nix b/pkgs/by-name/ho/home-assistant-cli/package.nix
index a332a5e2eb80..1af695081b79 100644
--- a/pkgs/by-name/ho/home-assistant-cli/package.nix
+++ b/pkgs/by-name/ho/home-assistant-cli/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "homeassistant-cli";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "home-assistant-cli";
     tag = finalAttrs.version;
-    hash = "sha256-LF6JXELAP3Mvta3RuDUs4UiQ7ptNFh0vZmPh3ICJFRY=";
+    hash = "sha256-9INnEcDmskrHPCr+awtHmlM3Wc2iIHZqKZHDKFAwcvE=";
   };
 
   pythonRelaxDeps = true;
@@ -30,10 +30,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     jinja2
     jsonpath-ng
     netdisco
-    regex
+    packaging
     requests
     ruamel-yaml
     tabulate
+    zeroconf
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.opentelemetry-api: use finalAttrs
Date: Sun, 08 Nov 2026 22:59:56 +0000
Message-ID: <585167.patch.4d98c78ff2c6@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/4d98c78ff2c63c5a38275fd18cd9ae3df2d377a6
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 .../python-modules/opentelemetry-api/default.nix       | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index 2338b79cdfd4..98248b825ad4 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  self = buildPythonPackage rec {
+  self = buildPythonPackage (finalAttrs: {
     pname = "opentelemetry-api";
     version = "1.46.2";
     pyproject = true;
@@ -21,11 +21,11 @@ let
     src = fetchFromGitHub {
       owner = "open-telemetry";
       repo = "opentelemetry-python";
-      tag = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-YrzKKmbhMvEG9Axp9jcXq5PUAL+bBhVhYqG/hNZQi0c=";
     };
 
-    sourceRoot = "${src.name}/opentelemetry-api";
+    sourceRoot = "${finalAttrs.src.name}/opentelemetry-api";
 
     build-system = [ hatchling ];
 
@@ -60,10 +60,10 @@ let
     meta = {
       homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/opentelemetry-api";
       description = "OpenTelemetry Python API";
-      changelog = "https://github.com/open-telemetry/opentelemetry-python/releases/tag/${src.tag}";
+      changelog = "https://github.com/open-telemetry/opentelemetry-python/releases/tag/${finalAttrs.src.tag}";
       license = lib.licenses.asl20;
       maintainers = [ lib.maintainers.natsukium ];
     };
-  };
+  });
 in
 self

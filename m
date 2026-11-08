From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.opentelemetry-propagator-aws-xray: fix version
Date: Sun, 08 Nov 2026 22:59:57 +0000
Message-ID: <585167.patch.c17bb3f945a6@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/c17bb3f945a6577ad160625c10ed0130d8e12cbe
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-propagator-aws-xray/default.nix              | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix b/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
index 663b87c6c7c2..5ce62d87eb69 100644
--- a/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
@@ -11,8 +11,9 @@
 }:
 
 buildPythonPackage {
-  inherit (opentelemetry-instrumentation) version src;
+  inherit (opentelemetry-instrumentation) src;
   pname = "opentelemetry-propagator-aws-xray";
+  version = "1.1.0.dev";
   pyproject = true;
 
   sourceRoot = "${opentelemetry-instrumentation.src.name}/propagator/opentelemetry-propagator-aws-xray";

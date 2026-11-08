From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.opentelemetry-propagator-aws-xray: fix version
Date: Sun, 08 Nov 2026 22:59:58 +0000
Message-ID: <585167.patch.bdffaa5f835d@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/bdffaa5f835df0ed2328e006f24e18bd6b9e939e
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108225958.zbi1lO6I3Z9m1VVTvib43od3NGgPSztRQooQmJLV63g@z>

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

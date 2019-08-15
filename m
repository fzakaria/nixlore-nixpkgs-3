From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-synapse: 1.2.1 -> 1.3.0
Date: Thu, 15 Aug 2019 13:26:01 +0000
Message-ID: <66677.patch.90e28d2c9bb6@nixpkgs.nixlore.dev>
In-Reply-To: <66677@nixpkgs.nixlore.dev>
References: <66677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66677/commits/90e28d2c9bb6f910914aff26e973335f6139393a
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 07c7f5207171..35c3a702aa0c 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -23,11 +23,11 @@ let
 
 in buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.2.1";
+  version = "1.3.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0pr17n52vdq490q6c282nqnn51j5k0lf7mzaazpxjy4q86pxdfy5";
+    sha256 = "1fclardg0mmx8d8kg4f988zf6sw9p07ac79m19j87ivi8fa08abz";
   };
 
   patches = [
@@ -65,6 +65,7 @@ in buildPythonApplication rec {
     pysaml2
     pyyaml
     requests
+    sdnotify
     signedjson
     sortedcontainers
     treq

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/74] python3Packages.primp: 2.0.2 -> 2.0.3
Date: Thu, 31 Dec 2026 04:00:04 +0000
Message-ID: <609704.patch.0611a691c208@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/0611a691c208a638fa026ab4174abc44d0ee9c98
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index eb902d58109d..d278d783654e 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -14,21 +14,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "primp";
-  version = "2.0.2";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "primp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5vzI2BrYKHq6s/cG3KqLgZgBJuiCYDPNQyf3WM/+zaw=";
+    hash = "sha256-XkvEjKq6guah5ocqgYJU/D+eI4Cgr89BLnCjgH3hsHY=";
   };
 
   buildAndTestSubdir = "crates/primp-python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Rfe7diYEUy2unWj0v/tVOr9uLMzVXIejEsK3CcXhLQQ=";
+    hash = "sha256-5IHCZ15iC8DNbkiRT/MgzI1HxqmosCsYp0d/ZPdXofo=";
   };
 
   nativeBuildInputs = [

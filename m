From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastecdsa: 4.0.0 -> 4.0.1
Date: Thu, 31 Dec 2026 19:22:54 +0000
Message-ID: <609926.patch.c2fcbb3f4163@nixpkgs.nixlore.dev>
In-Reply-To: <609926@nixpkgs.nixlore.dev>
References: <609926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609926/commits/c2fcbb3f4163de3401e94151ed9a84ff8fc88045
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastecdsa/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastecdsa/default.nix b/pkgs/development/python-modules/fastecdsa/default.nix
index 02a281b8ea7d..47a1536b1eda 100644
--- a/pkgs/development/python-modules/fastecdsa/default.nix
+++ b/pkgs/development/python-modules/fastecdsa/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastecdsa";
-  version = "4.0.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AntonKueltz";
     repo = "fastecdsa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LZVFcobDZAHobQChkCJGlkB3UcolIDAmFGpBG4El6nw=";
+    hash = "sha256-fd7BxgnuQgrMs+dX8CNdlcIQuS9xb6OWXM2sTWYB5lA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-f0XeCUQnj+k+/NANeCs9cvuFKUiYY0mlMgAkWYpr87o=";
+    hash = "sha256-9bpvvBkWs2cSNzH20ZtiIGL6tsAHZ6Pud/e69OyJc4s=";
   };
 
   build-system = [

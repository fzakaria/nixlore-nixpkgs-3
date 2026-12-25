From: "0xda157" <da157@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewaita: 1.1.1 -> 1.1.8
Date: Fri, 25 Dec 2026 02:23:16 +0000
Message-ID: <607108.patch.89ba02356aae@nixpkgs.nixlore.dev>
In-Reply-To: <607108@nixpkgs.nixlore.dev>
References: <607108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607108/commits/89ba02356aae756e5ab9048187ebed03cf51e908
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewaita/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index b02ff2a80667..54f834a00b58 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -17,7 +17,7 @@
   nix-update-script,
 }:
 let
-  version = "1.1.1";
+  version = "1.1.8";
 in
 python3Packages.buildPythonApplication {
   pname = "rewaita";
@@ -28,14 +28,9 @@ python3Packages.buildPythonApplication {
     owner = "SwordPuffin";
     repo = "Rewaita";
     tag = "v${version}";
-    hash = "sha256-T9GQuhMkCEUFX2BpTTQ+zKhDpSxtVKuncITtm7nqzyY=";
+    hash = "sha256-HrgNQbNsLPEXeRXCdczaTqNIP2Wy/JHmYzTaZFM9eTQ=";
   };
 
-  postPatch = ''
-    substituteInPlace src/window.py \
-      --replace-fail 'shutil.copy(' 'shutil.copyfile('
-  '';
-
   nativeBuildInputs = [
     meson
     ninja

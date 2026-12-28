From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotonoha: 0.3.1 -> 0.4.1
Date: Mon, 28 Dec 2026 18:27:58 +0000
Message-ID: <608600.patch.bd1958ee6e0b@nixpkgs.nixlore.dev>
In-Reply-To: <608600@nixpkgs.nixlore.dev>
References: <608600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608600/commits/bd1958ee6e0bbfaa391fa89252434f08be2f761d
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotonoha/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kotonoha/package.nix b/pkgs/by-name/ko/kotonoha/package.nix
index 7c3088ded91b..ea0042d1ded7 100644
--- a/pkgs/by-name/ko/kotonoha/package.nix
+++ b/pkgs/by-name/ko/kotonoha/package.nix
@@ -14,14 +14,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kotonoha";
-  version = "0.3.1";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "locez";
     repo = "kotonoha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4S1ervaJ1RJPN+on4RqEYAffkVVQng/cxCRWc+QRuDo=";
+    hash = "sha256-2Z/waBJ239gwO1hF9ugLo0rYltmXI/o2WBEKeEAr2+w=";
   };
 
   build-system = [ python3Packages.scikit-build-core ];
@@ -45,8 +45,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     aiohttp
     dbus-fast
+    keyring
     mutagen
     pyqt6
+    pyyaml
     qasync
   ];
 

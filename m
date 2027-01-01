From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] keepwn: patch version
Date: Fri, 01 Jan 2027 23:23:27 +0000
Message-ID: <610352.patch.5591dfde9037@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/5591dfde9037f16602ab55d21bc2748e02c56547
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepwn/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keepwn/package.nix b/pkgs/by-name/ke/keepwn/package.nix
index 2ac9929def7d..2561d8486e84 100644
--- a/pkgs/by-name/ke/keepwn/package.nix
+++ b/pkgs/by-name/ke/keepwn/package.nix
@@ -17,6 +17,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-z2+l7zOexcqbwkrdmB3EcYIjnGlproINF51Pcpp7Nz4=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="0.4.0",' 'version="${finalAttrs.version}",'
+  '';
+
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
@@ -41,7 +46,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Tool to automate KeePass discovery and secret extraction";
     homepage = "https://github.com/Orange-Cyberdefense/KeePwn";
-    changelog = "https://github.com/Orange-Cyberdefense/KeePwn/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/Orange-Cyberdefense/KeePwn/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "keepwn";

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] smbmap: patch version
Date: Fri, 01 Jan 2027 23:23:16 +0000
Message-ID: <610352.patch.442a578836e6@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/442a578836e62b6fe38632ae3c02d643e2197433
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smbmap/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smbmap/package.nix b/pkgs/by-name/sm/smbmap/package.nix
index 3baf5265e4db..b9e5e7a1e95c 100644
--- a/pkgs/by-name/sm/smbmap/package.nix
+++ b/pkgs/by-name/sm/smbmap/package.nix
@@ -16,6 +16,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-jJDDrHBZWlDOQ/gI6x2Vy+ljXm+9lcBIt8XG/npNa6M=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version = "1.10.7"' 'version = "${finalAttrs.version}"'
+  '';
+
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
@@ -34,7 +39,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   meta = {
     description = "SMB enumeration tool";
     homepage = "https://github.com/ShawnDEvans/smbmap";
-    changelog = "https://github.com/ShawnDEvans/smbmap/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ShawnDEvans/smbmap/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "smbmap";

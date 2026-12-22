From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modsecurity_standalone: 2.9.15 -> 2.9.17
Date: Tue, 22 Dec 2026 16:41:27 +0000
Message-ID: <606025.patch.b38bb18e79ce@nixpkgs.nixlore.dev>
In-Reply-To: <606025@nixpkgs.nixlore.dev>
References: <606025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606025/commits/b38bb18e79ce26844b4e49b586d25466e74fe800
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/mo/modsecurity_standalone/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
index 78876f6451a7..77cd93a1b5c5 100644
--- a/pkgs/by-name/mo/modsecurity_standalone/package.nix
+++ b/pkgs/by-name/mo/modsecurity_standalone/package.nix
@@ -23,14 +23,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "modsecurity";
-  version = "2.9.15";
+  version = "2.9.17";
 
   src = fetchFromGitHub {
     owner = "owasp-modsecurity";
     repo = "modsecurity";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-gxR4OpY0Z9X0o0Bt3Oq921x1djxIUSCCwdXxI2CmhoM=";
+    hash = "sha256-NM3xYrFcyvIXw8ea8DKqfvgnJvZG6ZAqZ3TKHf8srLA=";
   };
 
   nativeBuildInputs = [
@@ -81,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source, cross-platform web application firewall (WAF)";
     license = lib.licenses.asl20;
     homepage = "https://github.com/owasp-modsecurity/ModSecurity";
+    changelog = "https://github.com/owasp-modsecurity/ModSecurity/releases/tag/v${finalAttrs.version}";
+    mainProgram = "mlogc";
     maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };

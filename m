From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] doxygen: add updateScript
Date: Thu, 31 Dec 2026 17:41:08 +0000
Message-ID: <609911.patch.62ba2e01006a@nixpkgs.nixlore.dev>
In-Reply-To: <609911@nixpkgs.nixlore.dev>
References: <609911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609911/commits/62ba2e01006af12e8d795aad7e01ca31aa64cdad
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxygen/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/do/doxygen/package.nix b/pkgs/by-name/do/doxygen/package.nix
index e89e9ab75f48..05ebd7a3f12f 100644
--- a/pkgs/by-name/do/doxygen/package.nix
+++ b/pkgs/by-name/do/doxygen/package.nix
@@ -12,6 +12,7 @@
   spdlog,
   fmt,
   sqlite,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -81,6 +82,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "Release_(\\d+)_(\\d+)_(\\d+)"
+    ];
+  };
+
   meta = {
     license = lib.licenses.gpl2Plus;
     homepage = "https://www.doxygen.nl";

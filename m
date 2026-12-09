From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] liblo: add pkg-config check
Date: Wed, 09 Dec 2026 03:06:30 +0000
Message-ID: <599679.patch.9c60043bb52c@nixpkgs.nixlore.dev>
In-Reply-To: <599679@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679/commits/9c60043bb52c293945fd0abdf6264e139ba7980c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/liblo/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
index a74273120c07..9e9d67253549 100644
--- a/pkgs/by-name/li/liblo/package.nix
+++ b/pkgs/by-name/li/liblo/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   doxygen,
+  pkgConfigCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [ "--disable-network-tests" ];
   doCheck = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "liblo" ];
+
   meta = {
+    inherit (finalAttrs) pkgConfigModules;
     description = "Lightweight library for Open Sound Control (OSC)";
     homepage = "https://liblo.sourceforge.net/";
     changelog = "https://github.com/radarsat1/liblo/releases/tag/${finalAttrs.version}";

From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnice: enable strictDeps, enable structuredAttrs
Date: Tue, 15 Dec 2026 23:53:14 +0000
Message-ID: <603000.patch.356cbf9e5951@nixpkgs.nixlore.dev>
In-Reply-To: <603000@nixpkgs.nixlore.dev>
References: <603000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603000/commits/356cbf9e59512f8d5c565af8329791bcbee7fed4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnice/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 8c3626a7b9bb..8459a44a6f13 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -93,6 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     (lib.mesonOption "crypto-library" "openssl")
   ]
@@ -116,6 +118,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://gitlab.freedesktop.org/libnice/libnice/-/blob/${finalAttrs.version}/NEWS";
     description = "GLib ICE implementation";

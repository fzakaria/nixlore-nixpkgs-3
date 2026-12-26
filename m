From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qtpass: add updateScript
Date: Sat, 26 Dec 2026 16:45:46 +0000
Message-ID: <607696.patch.3495cac6e265@nixpkgs.nixlore.dev>
In-Reply-To: <607696@nixpkgs.nixlore.dev>
References: <607696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607696/commits/3495cac6e265f81f0f6f345d0f643e46284a3356
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtpass/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index ebfadee63faa..cfc6374f58a2 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -9,6 +9,7 @@
   pwgen,
   qrencode,
   makeWrapper,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -79,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -D qtpass.1 -t $out/share/man/man1
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Multi-platform GUI for pass, the standard unix password manager";
     mainProgram = "qtpass";

From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] mautrix-irc: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:57 +0000
Message-ID: <600133.patch.30ef94436dfa@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/30ef94436dfa83d6c9b70246ed3e55eb01cbc07a
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-irc/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-irc/package.nix b/pkgs/by-name/ma/mautrix-irc/package.nix
index bdd4262631d1..a1265f7808c5 100644
--- a/pkgs/by-name/ma/mautrix-irc/package.nix
+++ b/pkgs/by-name/ma/mautrix-irc/package.nix
@@ -1,16 +1,18 @@
 {
   lib,
-  buildGoModule,
   fetchFromGitHub,
+  mkMautrixBridge,
   nix-update-script,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge {
   pname = "mautrix-irc";
   version = "0-unstable-2026-12-16";
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "irc";
@@ -20,17 +22,15 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-hzemx6QXGKEUANonWMrUxK8IyZmAFXQDnEFwhN6XLj8=";
 
-  doCheck = true;
+  inherit withGoolm;
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
-    homepage = "https://github.com/mautrix/irc";
     description = "Matrix-IRC DM puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       logn
     ];
-    mainProgram = "mautrix-irc";
   };
-})
+}

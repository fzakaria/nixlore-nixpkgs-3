From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inadyn: add nettle to buildInputs
Date: Tue, 29 Dec 2026 17:07:02 +0000
Message-ID: <609016.patch.648c806b257e@nixpkgs.nixlore.dev>
In-Reply-To: <609016@nixpkgs.nixlore.dev>
References: <609016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609016/commits/648c806b257ec63e5afc94516451a2f548ce3bd3
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inadyn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/inadyn/package.nix b/pkgs/by-name/in/inadyn/package.nix
index bb98210c286f..0636f4dc6509 100644
--- a/pkgs/by-name/in/inadyn/package.nix
+++ b/pkgs/by-name/in/inadyn/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   pkg-config,
   gnutls,
+  nettle,
   libite,
   libconfuse,
 }:
@@ -27,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gnutls
+    nettle
     libite
     libconfuse
   ];

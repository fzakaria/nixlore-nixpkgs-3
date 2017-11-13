From: "Mathias Schreck" <schreck.mathias@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] nodejs: 8.6.0 -> 8.7.0
Date: Mon, 13 Nov 2017 04:21:41 +0000
Message-ID: <31585.patch.8713f20a2db2@nixpkgs.nixlore.dev>
In-Reply-To: <31585@nixpkgs.nixlore.dev>
References: <31585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31585/commits/8713f20a2db219ba95616df808014dd1c375aee7
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd9d780f894a0758ce0118945ee981d585116a3c)
---
 pkgs/development/web/nodejs/v8.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v8.nix b/pkgs/development/web/nodejs/v8.nix
index 013cab8f57bc..560df06b8c53 100644
--- a/pkgs/development/web/nodejs/v8.nix
+++ b/pkgs/development/web/nodejs/v8.nix
@@ -10,11 +10,11 @@ let
   baseName = if enableNpm then "nodejs" else "nodejs-slim";
 in
   stdenv.mkDerivation (nodejs // rec {
-    version = "8.6.0";
+    version = "8.7.0";
     name = "${baseName}-${version}";
     src = fetchurl {
       url = "https://nodejs.org/download/release/v${version}/node-v${version}.tar.xz";
-      sha256 = "14vy9xnyfz44j460hkrx423g7acpzzyqlxiv6sgmna9qj8872w5i";
+      sha256 = "16mml3cwjnq7yf9yd67d2dybav3nvbnk89fkixs1wz7fd26d05ss";
     };
 
     patches = stdenv.lib.optionals stdenv.isDarwin [ ./no-xcode-v7.patch ];

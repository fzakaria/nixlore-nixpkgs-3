From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] kahip: 3.23 -> 3.33
Date: Tue, 22 Dec 2026 14:24:12 +0000
Message-ID: <605994.patch.a7c1938b100d@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/a7c1938b100d058f83fc6c86a599aa1e94cf44ed
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142412.YNi2ORa2wopZYJ62AQ6RKUo96q3Z8ZjxWrsCKg63864@z>

Diff: https://github.com/KaHIP/KaHIP/compare/v3.23...v3.33
Changelog: https://github.com/KaHIP/KaHIP/releases/tag/v3.33
Assisted-by: Antigravity (Gemini 4 Neon)
Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 pkgs/by-name/ka/kahip/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
index 9c288e465d9d..2480e18e05da 100644
--- a/pkgs/by-name/ka/kahip/package.nix
+++ b/pkgs/by-name/ka/kahip/package.nix
@@ -12,15 +12,21 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kahip";
-  version = "3.23";
+  version = "3.33";
 
   src = fetchFromGitHub {
     owner = "KaHIP";
     repo = "KaHIP";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-glT8UDk934N4Qb7ip57yGGTudhyfpU2Hz1mptZeBhmI=";
+    hash = "sha256-FcGGRIkew6B7PO+ZxTrDK9XzSjoSK+PUfTTbpBELZHw=";
   };
 
+  postPatch = ''
+    substituteInPlace lib/kahip.pc.in parallel/parallel_src/parhip_interface.pc.in \
+      --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@" \
+      --replace-fail "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@"
+  '';
+
   nativeBuildInputs = [
     cmake
   ]

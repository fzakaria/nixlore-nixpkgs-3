From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chiaki: switch from fetchgit to fetchFromSourcehut
Date: Tue, 15 Dec 2026 20:43:42 +0000
Message-ID: <602947.patch.3686f7cc9f52@nixpkgs.nixlore.dev>
In-Reply-To: <602947@nixpkgs.nixlore.dev>
References: <602947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602947/commits/3686f7cc9f5284eaf1dfd95b710418f342688991
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chiaki/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chiaki/package.nix b/pkgs/by-name/ch/chiaki/package.nix
index c654d1707bcd..c4ebd7284d74 100644
--- a/pkgs/by-name/ch/chiaki/package.nix
+++ b/pkgs/by-name/ch/chiaki/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromSourcehut,
   cmake,
   pkg-config,
   ffmpeg,
@@ -17,11 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "chiaki";
   version = "2.2.0-unstable-2026-01-04";
 
-  src = fetchgit {
-    url = "https://git.sr.ht/~thestr4ng3r/chiaki";
+  src = fetchFromSourcehut {
+    owner = "~thestr4ng3r";
+    repo = "chiaki";
     rev = "ab55cf4c95f7723faae08a546fbe14e0f6bddf45";
-    fetchSubmodules = true;
     hash = "sha256-GYhbq3QCyykMu5K1ITJ+XqNU593Gn3eBTM9coKmh/Vk=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [

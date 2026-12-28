From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notemap: switch from libressl to libretls
Date: Mon, 28 Dec 2026 23:48:52 +0000
Message-ID: <608732.patch.42e100802c66@nixpkgs.nixlore.dev>
In-Reply-To: <608732@nixpkgs.nixlore.dev>
References: <608732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608732/commits/42e100802c668adc95b4d359a1b47c01652953f9
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notemap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/notemap/package.nix b/pkgs/by-name/no/notemap/package.nix
index 7a06d143a32e..64daf0a8ec9a 100644
--- a/pkgs/by-name/no/notemap/package.nix
+++ b/pkgs/by-name/no/notemap/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   bashNonInteractive,
   pkg-config,
-  libressl,
+  libretls,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bashNonInteractive # Shebang of git-notemap
-    libressl
+    libretls
   ];
 
   meta = {

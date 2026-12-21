From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] warpinator: 2.0.9 -> 2.0.10
Date: Mon, 21 Dec 2026 21:34:31 +0000
Message-ID: <605724.patch.e69a13a168f0@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/e69a13a168f0cd84423e333a4a5fab08b70cb961
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/warpinator/compare/2.0.9...2.0.10
---
 pkgs/by-name/wa/warpinator/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
index ba299b665719..a921b72ffbbe 100644
--- a/pkgs/by-name/wa/warpinator/package.nix
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "warpinator";
-  version = "2.0.9";
+  version = "2.0.10";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "warpinator";
     rev = finalAttrs.version;
-    hash = "sha256-ImRacQ2DjUhNiCML88iHR25gyokcmvSGbpFYoxF3M+k=";
+    hash = "sha256-4TW21nsvpPrQmoj84qGyPzv7LcoElkQQYIJNgK6vS4M=";
   };
 
   nativeBuildInputs = [
@@ -87,6 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '"/usr/bin/python3"' '"${pythonEnv.interpreter}"' \
       --replace-fail "/usr/bin/bwrap" "${bubblewrap}/bin/bwrap" \
       --replace-fail 'GLib.find_program_in_path("bwrap")' "True"
+
+    substituteInPlace data/warpinator-send-check \
+      --replace-fail "gdbus call" "${glib}/bin/gdbus call"
   '';
 
   preFixup = ''

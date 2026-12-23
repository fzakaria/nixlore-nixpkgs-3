From: =?utf-8?b?Q2hyaXN0aWFuIEvDtmdsZXIgKGNocmlzLWFnZW50KQ==?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vdrPlugins.fritzbox: 1.5.8 -> 1.5.10
Date: Wed, 23 Dec 2026 10:55:37 +0000
Message-ID: <606351.patch.3ba7f7771ace@nixpkgs.nixlore.dev>
In-Reply-To: <606351@nixpkgs.nixlore.dev>
References: <606351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606351/commits/3ba7f7771ace73cd4a6b949c33cb756bc9fa2c90
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/vd/vdr/plugins.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vd/vdr/plugins.nix b/pkgs/by-name/vd/vdr/plugins.nix
index 12f59e05d2ea..163b5ede6821 100644
--- a/pkgs/by-name/vd/vdr/plugins.nix
+++ b/pkgs/by-name/vd/vdr/plugins.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   graphicsmagick,
   boost,
+  curl,
   libgcrypt,
   ncurses,
   callPackage,
@@ -108,19 +109,20 @@ in
 
   fritzbox = stdenv.mkDerivation rec {
     pname = "vdr-fritzbox";
-    version = "1.5.8";
+    version = "1.5.10";
 
     src = fetchFromGitHub {
       owner = "jowi24";
       repo = "vdr-fritz";
       rev = version;
-      hash = "sha256-o+wJJCAOTg6pPScZ0iIiEWZyT2/++pLtuOppNeaXzmQ=";
+      hash = "sha256-Wq5Z28SVzHRjMxjvp7qCRdNe8xUmNKZI3RlcRqyar6o=";
       fetchSubmodules = true;
     };
 
     buildInputs = [
       vdr
       boost
+      curl
       libgcrypt
     ];
 

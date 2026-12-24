From: =?utf-8?b?Q2hyaXN0aWFuIEvDtmdsZXIgKGNocmlzLWFnZW50KQ==?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vdrPlugins.fritzbox: 1.5.8 -> 1.5.10
Date: Thu, 24 Dec 2026 12:12:08 +0000
Message-ID: <606885.patch.594aa55c8dfc@nixpkgs.nixlore.dev>
In-Reply-To: <606885@nixpkgs.nixlore.dev>
References: <606885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606885/commits/594aa55c8dfcd05038f4209564cf1903080638fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
(cherry picked from commit 610c8b3d4d3821869cff7ca106c48b1fde422f84)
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
 

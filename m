From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/53] libgdstk: 1.0.0 -> 1.0.2
Date: Thu, 19 Nov 2026 16:44:52 +0000
Message-ID: <590520.patch.743695d64df4@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/743695d64df40a3e606b309e26ec068ed9590470
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/heitzmann/gdstk/blob/v1.0.2/CHANGELOG.md
Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/li/libgdstk/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgdstk/package.nix b/pkgs/by-name/li/libgdstk/package.nix
index cf7ae872be40..89014fcb9ac6 100644
--- a/pkgs/by-name/li/libgdstk/package.nix
+++ b/pkgs/by-name/li/libgdstk/package.nix
@@ -15,16 +15,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgdstk";
-  version = "1.0.0";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "heitzmann";
     repo = "gdstk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YDTtjHhc3mXDWj6Tg9ud1h95g2sQ9no1RLd0/cKJxEU=";
+    hash = "sha256-PQ8KdUGQ2zXU7I6XaDpw6pwQGVKbsVuzsD+5T+jtVK8=";
   };
 
+  # CMAKE_INSTALL_{LIB,INCLUDE}DIR are absolute in nixpkgs
+  postPatch = ''
+    substituteInPlace cmake/gdstk.pc.in \
+      --replace-fail '${"$"}{prefix}/@CMAKE_INSTALL_LIBDIR@' '@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail '${"$"}{prefix}/@CMAKE_INSTALL_INCLUDEDIR@' '@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja

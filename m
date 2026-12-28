From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libretro.melondsds: fix build on darwin
Date: Mon, 28 Dec 2026 02:52:56 +0000
Message-ID: <608313.patch.f7a5eb652afd@nixpkgs.nixlore.dev>
In-Reply-To: <608313@nixpkgs.nixlore.dev>
References: <608313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608313/commits/f7a5eb652afd2f00e0724a8c9a45fb9f581445dd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/melondsds.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/melondsds.nix b/pkgs/by-name/li/libretroPackages/cores/melondsds.nix
index 5574af699225..52b2b496b80b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/melondsds.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/melondsds.nix
@@ -73,6 +73,10 @@ mkLibretroCore rec {
 
     substituteInPlace src/libretro/CMakeLists.txt \
       --replace-fail "include(embed-binaries)" "include(${embed-binaries-src}/cmake/embed-binaries.cmake)"
+
+    # Directories copied from the store are read-only, and macOS can't rename those
+    substituteInPlace cmake/libslirp.cmake \
+      --replace-fail 'DESTINATION "''${libslirp_BINARY_DIR}/include")' 'DESTINATION "''${libslirp_BINARY_DIR}/include" NO_SOURCE_PERMISSIONS)'
   '';
 
   makefile = "";

From: "Ashley Nelson" <amn@fantashley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] or-tools: set the patch version
Date: Tue, 29 Dec 2026 20:23:54 +0000
Message-ID: <609091.patch.4dc98e5eddb7@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/4dc98e5eddb711e01abeea26c52b5406bc8afa62
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/or/or-tools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index 54cf6ba7b8aa..8915bd6a8633 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -152,6 +152,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CMAKE_BUILD_WITH_INSTALL_NAME_DIR" true)
   ];
 
+  # Without git history, the build falls back to 9999 as the patch version.
+  env.OR_TOOLS_PATCH = "0";
+
   strictDeps = true;
 
   nativeBuildInputs = [

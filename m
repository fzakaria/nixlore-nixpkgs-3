From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azurite: fix unpatched shebang
Date: Sun, 27 Dec 2026 01:43:41 +0000
Message-ID: <607845.patch.8dcd2b3ed64c@nixpkgs.nixlore.dev>
In-Reply-To: <607845@nixpkgs.nixlore.dev>
References: <607845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607845/commits/8dcd2b3ed64c3482bf41861baafe2d1485a4a70d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index 832b30979256..a80e789bc7bf 100644
--- a/pkgs/by-name/az/azurite/package.nix
+++ b/pkgs/by-name/az/azurite/package.nix
@@ -5,6 +5,7 @@
   clang_20,
   fetchFromGitHub,
   libsecret,
+  bashNonInteractive,
   nodejs-slim,
   pkg-config,
 }:
@@ -30,6 +31,8 @@ buildNpmPackage (finalAttrs: {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libsecret
+  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
+    bashNonInteractive # for azurite-cli.sh
   ];
 
   # @vscode/vsce-sign's postinstall script fails on exotic architectures.

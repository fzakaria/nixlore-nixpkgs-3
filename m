From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] azurite: fix unpatched shebang
Date: Sun, 27 Dec 2026 01:43:42 +0000
Message-ID: <607845.patch.9f6ba6e58a94@nixpkgs.nixlore.dev>
In-Reply-To: <607845@nixpkgs.nixlore.dev>
References: <607845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607845/commits/9f6ba6e58a94b752992f43ed2128c54ee5a690a0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index fce129ec8bfa..ec57573b4e1b 100644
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
 
   strictDeps = true;

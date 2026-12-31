From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] azurite: fix unpatched shebang
Date: Thu, 31 Dec 2026 04:00:24 +0000
Message-ID: <609704.patch.9e5a0f088bf5@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/9e5a0f088bf556df059972b6a1cd59722e6caf49
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index 832b30979256..0ea199623d7d 100644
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
@@ -28,9 +29,13 @@ buildNpmPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ clang_20 ]; # clang_21 breaks @vscode/vsce's optional dependency keytar
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    libsecret
-  ];
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      libsecret
+    ]
+    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
+      bashNonInteractive # for azurite-cli.sh
+    ];
 
   # @vscode/vsce-sign's postinstall script fails on exotic architectures.
   # We ignore the scripts, and this does not change the output.

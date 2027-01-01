From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mago: fix build on Darwin
Date: Fri, 01 Jan 2027 10:39:46 +0000
Message-ID: <610103.patch.0b566cd5d6bb@nixpkgs.nixlore.dev>
In-Reply-To: <610103@nixpkgs.nixlore.dev>
References: <610103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610103/commits/0b566cd5d6bb53b012fad870fa0d629c55ae4738
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mago/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 57cd2a32ebc9..59ac7d65658d 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -7,6 +7,7 @@
   gitMinimal,
   installShellFiles,
   pkg-config,
+  rust-jemalloc-sys,
   zstd,
   versionCheckHook,
 }:
@@ -34,6 +35,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     aws-lc
     zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    rust-jemalloc-sys
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

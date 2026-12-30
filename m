From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openexr: use ninja
Date: Wed, 30 Dec 2026 21:18:22 +0000
Message-ID: <609579.patch.f0422b2c98e4@nixpkgs.nixlore.dev>
In-Reply-To: <609579@nixpkgs.nixlore.dev>
References: <609579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609579/commits/f0422b2c98e4b5ca5bf9f66fc2f42c060377be73
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the ninja build backend for cmake is marginally faster and provides
better build progress reporting than make, which was useful for me while
staring at these logs while devendoring and investigating the build.
---
 pkgs/by-name/op/openexr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
index 3416c6132f36..0a2ac6ecbef1 100644
--- a/pkgs/by-name/op/openexr/package.nix
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  ninja,
   ctestCheckHook,
   imath,
   libdeflate,
@@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    ninja
     pkg-config
   ];
   propagatedBuildInputs = [

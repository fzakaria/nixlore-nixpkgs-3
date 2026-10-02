From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aardvark-dns: fix build with musl
Date: Fri, 02 Oct 2026 06:26:22 +0000
Message-ID: <569314.patch.ecff2c4179fb@nixpkgs.nixlore.dev>
In-Reply-To: <569314@nixpkgs.nixlore.dev>
References: <569314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569314/commits/ecff2c4179fb85fdf4a5acdb4f3eaec67cff08e1
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

musl does not provide a close_range libc wrapper, causing the package to
fail to compile. Backport the upstream raw syscall fallback until the next
release includes it.
---
 pkgs/by-name/aa/aardvark-dns/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/aa/aardvark-dns/package.nix b/pkgs/by-name/aa/aardvark-dns/package.nix
index cb59f4044e47..43c5a04226fd 100644
--- a/pkgs/by-name/aa/aardvark-dns/package.nix
+++ b/pkgs/by-name/aa/aardvark-dns/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch2,
   nixosTests,
 }:
 
@@ -16,6 +17,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-EQFTkJQaW4f6AFmMP5h24ugK5st1rg9c/QK3WjBORAQ=";
   };
 
+  patches = [
+    # Fix builds on musl.
+    # https://github.com/containers/aardvark-dns/pull/731
+    (fetchpatch2 {
+      url = "https://github.com/containers/aardvark-dns/commit/9e73fd8ddde844d755f3f992ca9cd7bb0502d87e.patch?full_index=1";
+      hash = "sha256-gUUI5UT7iHXHbDNgzhuooyeZAJ4/IX/QbLIcAPhwF3k=";
+    })
+  ];
+
   cargoHash = "sha256-nTcAuhfez2ub+4z9E2YGp5i+JJr9K/PpG22ZvMW5ni4=";
 
   passthru.tests = { inherit (nixosTests) podman; };

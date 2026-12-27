From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: fix build with cargo 1.100
Date: Sun, 27 Dec 2026 14:20:40 +0000
Message-ID: <608070.patch.744b0b31bd4a@nixpkgs.nixlore.dev>
In-Reply-To: <608070@nixpkgs.nixlore.dev>
References: <608070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608070/commits/744b0b31bd4afadd8373940b5a469712d3648516
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index af7d7caceb73..5214d4b61ba3 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -100,7 +100,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # copy the build.rs generated c-api headers
       # https://github.com/rust-lang/cargo/issues/9661
       mkdir $dev
-      cp -r target/${cargoShortTarget}/release/build/wasmtime-c-api-impl-*/out/include $dev/include
+      cp -r target/${cargoShortTarget}/release/build/wasmtime-c-api-impl/*/out/include $dev/include
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       install_name_tool -id \

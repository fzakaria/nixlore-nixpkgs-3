From: "Brayd" <info@braydmedia.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/en/ente-desktop/package.nix
Date: Mon, 21 Dec 2026 21:22:09 +0000
Message-ID: <605720.patch.4deb35681401@nixpkgs.nixlore.dev>
In-Reply-To: <605720@nixpkgs.nixlore.dev>
References: <605720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605720/commits/4deb35681401c080a1345e14ce2932b85d886697
X-GitHub-Login: br4yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: wrenchd <hello@wrenchd.dev>
---
 pkgs/by-name/en/ente-desktop/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 7bc91edba937..3a053bf24787 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -85,12 +85,6 @@ let
           substituteInPlace $(grep -lF "wasm-pack " packages/wasm/*/package.json) \
             --replace-fail "wasm-pack " ${lib.escapeShellArg "${wasm-pack}/bin/wasm-pack "}
 
-          # The cast bindings disable reference-types and rebuild std with nightly
-          # `-Z build-std` to support Chromecast browsers. Within the desktop app
-          # they only run in Electron, so build them with the stable toolchain.
-          substituteInPlace packages/wasm/cast/package.json \
-            --replace-fail " -- -Z build-std=panic_abort,std" ""
-          rm ../rust/bindings/wasm/cast/.cargo/config.toml
         '';
       };
 in

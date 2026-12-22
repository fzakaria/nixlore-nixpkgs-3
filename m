From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] rustPlatform.buildRustPackage: export RUST_LOG only when logLevel is set
Date: Tue, 22 Dec 2026 11:38:08 +0000
Message-ID: <605959.patch.67bf0d7b0c24@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959/commits/67bf0d7b0c240462352161c9e47fbce0fc17309f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

logLevel defaults to "", so every package was built and tested with
RUST_LOG set to an empty string. Logging crates such as env_logger treat
an empty RUST_LOG as an explicit filter instead of falling back to the
program's default, which hides output that tests check for.
---
 pkgs/build-support/rust/build-rust-package/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 4239fac61b13..9342e233121e 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -84,7 +84,7 @@ lib.extendMkDerivation {
         in
         {
           PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
-          RUST_LOG = logLevel;
+          ${if logLevel != "" then "RUST_LOG" else null} = logLevel;
           # Prevent shadowing *_RUSTFLAGS environment variables
           ${if args ? RUSTFLAGS || isDarwinDebug then "RUSTFLAGS" else null} =
             lib.optionalString isDarwinDebug "-C split-debuginfo=packed "

From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Carnix: adding new crate overrides
Date: Wed, 24 Jan 2018 14:30:30 +0000
Message-ID: <34228.patch.749510ba0a69@nixpkgs.nixlore.dev>
In-Reply-To: <34228@nixpkgs.nixlore.dev>
References: <34228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34228/commits/749510ba0a69b09d2b45681a7b170bfaa2ffdd27
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index c074d46a7f75..d616a7a42ed9 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -1,4 +1,4 @@
-{ pkgconfig, sqlite, openssl, ... }:
+{ pkgconfig, sqlite, openssl, libsodium, ... }:
 
 {
   libsqlite3-sys = attrs: {
@@ -7,4 +7,7 @@
   openssl-sys = attrs: {
     buildInputs = [ pkgconfig openssl ];
   };
+  thrussh-libsodium = attrs: {
+    buildInputs = [ pkgconfig libsodium ];
+  };
 }

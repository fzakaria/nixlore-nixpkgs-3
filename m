From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] New Rust crate override: pq-sys
Date: Wed, 24 Jan 2018 14:30:31 +0000
Message-ID: <34228.patch.41637b82fb70@nixpkgs.nixlore.dev>
In-Reply-To: <34228@nixpkgs.nixlore.dev>
References: <34228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34228/commits/41637b82fb70ffd7d43549a0945fe597a3a11c6a
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index d616a7a42ed9..62f9fb467df1 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -1,4 +1,4 @@
-{ pkgconfig, sqlite, openssl, libsodium, ... }:
+{ pkgconfig, sqlite, openssl, libsodium, postgresql, ... }:
 
 {
   libsqlite3-sys = attrs: {
@@ -10,4 +10,7 @@
   thrussh-libsodium = attrs: {
     buildInputs = [ pkgconfig libsodium ];
   };
+  pq-sys = attr: {
+    buildInputs = [ pkgconfig postgresql ];
+  };
 }

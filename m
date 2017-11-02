From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/48] defaultCrateOverrides without { pkgs } argument
Date: Thu, 02 Nov 2017 20:08:21 +0000
Message-ID: <31150.patch.993d37605927@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/993d3760592754bd9bdbbcac3e618d58d33c898b
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/defaultCrateOverrides.nix | 3 +--
 pkgs/top-level/all-packages.nix                   | 2 ++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/defaultCrateOverrides.nix b/pkgs/build-support/rust/defaultCrateOverrides.nix
index 587dd1799ffd..0c6b4d9f9834 100644
--- a/pkgs/build-support/rust/defaultCrateOverrides.nix
+++ b/pkgs/build-support/rust/defaultCrateOverrides.nix
@@ -1,6 +1,5 @@
-{ pkgs, ... }:
+{ pkgconfig, sqlite, openssl, ... }:
 
-with pkgs;
 {
   libsqlite3-sys = attrs: { buildInputs = [ pkgconfig sqlite ] ++ (attrs.buildInputs or []); };
   openssl-sys = attrs: { buildInputs = [ pkgconfig openssl ] ++ (attrs.buildInputs or []); };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8cc009644ff..230abd6d4555 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6221,6 +6221,8 @@ with pkgs;
 
   carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix_0_4_8;
 
+  defaultCrateOverrides = callPackage ../build-support/rust/defaultCrateOverrides.nix { };
+
   rustPlatform = recurseIntoAttrs (makeRustPlatform rust);
 
   makeRustPlatform = rust: lib.fix (self:

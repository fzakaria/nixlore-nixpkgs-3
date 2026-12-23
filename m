From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dev-static
Date: Wed, 23 Dec 2026 22:49:49 +0000
Message-ID: <606683.patch.844f35f3b8d1@nixpkgs.nixlore.dev>
In-Reply-To: <606683@nixpkgs.nixlore.dev>
References: <606683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606683/commits/844f35f3b8d13a5293a9aa62fe5c5d22eea7cc1b
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/bootstrap.nix   | 2 +-
 pkgs/development/compilers/rust/print-hashes.sh | 2 +-
 pkgs/development/compilers/rust/rustc.nix       | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/bootstrap.nix b/pkgs/development/compilers/rust/bootstrap.nix
index e01dac1e9435..d0c3a50ddf31 100644
--- a/pkgs/development/compilers/rust/bootstrap.nix
+++ b/pkgs/development/compilers/rust/bootstrap.nix
@@ -10,7 +10,7 @@ let
   platform = stdenv.hostPlatform.rust.rustcTarget;
 
   src = fetchurl {
-    url = "https://static.rust-lang.org/dist/rust-${version}-${platform}.tar.gz";
+    url = "https://dev-static.rust-lang.org/dist/rust-${version}-${platform}.tar.gz";
     sha256 = hashes.${platform} or (throw "missing bootstrap url for platform ${platform}");
   };
 
diff --git a/pkgs/development/compilers/rust/print-hashes.sh b/pkgs/development/compilers/rust/print-hashes.sh
index 44df681237c4..836fe9919e8a 100755
--- a/pkgs/development/compilers/rust/print-hashes.sh
+++ b/pkgs/development/compilers/rust/print-hashes.sh
@@ -26,7 +26,7 @@ PLATFORMS=(
   loongarch64-unknown-linux-musl
   x86_64-unknown-freebsd
 )
-BASEURL=https://static.rust-lang.org/dist
+BASEURL=https://dev-static.rust-lang.org/dist
 VERSION=${1:-}
 DATE=${2:-}
 
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 8d3326f36d74..760de56453fd 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   inherit version;
 
   src = fetchurl {
-    url = "https://static.rust-lang.org/dist/rustc-${version}-src.tar.gz";
+    url = "https://dev-static.rust-lang.org/dist/rustc-${version}-src.tar.gz";
     inherit sha256;
     # See https://nixos.org/manual/nixpkgs/stable/#using-git-bisect-on-the-rust-compiler
     passthru.isReleaseTarball = true;

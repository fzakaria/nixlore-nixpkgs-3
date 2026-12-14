From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.5.1 -> 19.6.1
Date: Mon, 14 Dec 2026 09:51:48 +0000
Message-ID: <602256.patch.e95126cd27d3@nixpkgs.nixlore.dev>
In-Reply-To: <602256@nixpkgs.nixlore.dev>
References: <602256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602256/commits/e95126cd27d355ffa49b51b98b5189813204dff6
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omp/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 683f64867976..5a3e77ff8f22 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.5.1";
+  version = "19.6.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EIqEQER7HAUi4mpBvoUUlnqxxy1TnQ20adB76kC5CwI=";
+    hash = "sha256-3WdVUYFe8QqFrCyjb9dN/yGjFq0yy/g2bV/VapfSib0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-eD35KVa4glv3mLJieO30ZRQCC3EXgPPvuSL0huUhTas=";
+    hash = "sha256-evErL6Wt9dUruRStKxqUq6WfMKpyvzRXwZtNw7SaEEk=";
   };
 
   postPatch = ''
@@ -65,7 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'rust-version = "1.101"' 'rust-version = "1.99"'
 
     substituteInPlace crates/shell/src/bash/vm/proc.rs \
-      --replace-fail 'pub const fn has_work(&self)' 'pub fn has_work(&self)'
+      --replace-fail 'pub const fn has_work(&self)' 'pub fn has_work(&self)' \
+      --replace-fail 'pub const fn has_code(&self)' 'pub fn has_code(&self)'
 
     substituteInPlace crates/natives/src/desktop/macos/session.rs \
       --replace-fail \

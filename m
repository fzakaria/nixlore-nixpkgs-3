From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cargo: append `gitMinimal` to PATH by default
Date: Wed, 23 Dec 2026 22:49:50 +0000
Message-ID: <606683.patch.0a05d6cb3c22@nixpkgs.nixlore.dev>
In-Reply-To: <606683@nixpkgs.nixlore.dev>
References: <606683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606683/commits/0a05d6cb3c221c490d9d727a8d85bf5439e62607
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 1.101.0, Cargo will default to fetching Git repositories with the
Git CLI by default [0].

Without this change,  Git isn't in PATH, users will get this warning
when fetching a Git dependency with Cargo:

```
warning: no compatible `git` found
note: this may become a hard error in the future, see <https://github.com/rust-lang/cargo/issues/17227>
help: to still use `git` for fetching, install it
help: to use builtin native git support, re-try with `net.git-fetch-with-cli = false`
https://doc.rust-lang.org/cargo/reference/config.html#netgit-fetch-with-cli
```

[0]: https://github.com/rust-lang/cargo/pull/17329
---
 pkgs/by-name/gi/gitMinimal/package.nix    | 2 +-
 pkgs/development/compilers/rust/cargo.nix | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
index 50ee182426e0..bcfd5f82ec1e 100644
--- a/pkgs/by-name/gi/gitMinimal/package.nix
+++ b/pkgs/by-name/gi/gitMinimal/package.nix
@@ -13,7 +13,7 @@ git.override (
     pythonSupport = false;
     perlSupport = false;
     withpcre2 = false;
-    cargo = buildPackages.cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
+    cargo = buildPackages.cargo.override { auditable = false; gitMinimal = null; }; # Break various Cargo->Git chains
     curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
   }
   // removeAttrs args [
diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 0fcdb265ea1c..b0a6f07db9e5 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -16,6 +16,7 @@
   makeWrapper,
   rustPlatform,
   rustc,
+  gitMinimal,
   auditable ? !cargo-auditable.meta.broken,
   cargo-auditable,
 }:
@@ -70,7 +71,7 @@ rustPlatform.buildRustPackage.override
     };
 
     postInstall = ''
-      wrapProgram "$out/bin/cargo" --suffix PATH : "${rustc}/bin"
+      wrapProgram "$out/bin/cargo" --suffix PATH : ${lib.escapeShellArg (lib.makeBinPath [ rustc gitMinimal ])}
 
       installManPage src/tools/cargo/src/etc/man/*
 

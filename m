From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Mon, 07 Dec 2026 11:06:33 +0000
Message-ID: <598119.r6220063641@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#pullrequestreview-6220063641
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207110633.QjTgz_UT2h1XlAp0IqJYfQXs2ZsH-GEdqTWNozysvI8@z>

https://github.com/rpm-software-management/rpm-sequoia/blob/8e0b76e1e75c83d7d8e6f38976b0c83b52ebe7ee/Cargo.toml#L45
`rpm-sequoia` should probably also be switched to openssl? I believe that one is part of the same ecosystem.

From what i can tell, the `nettle-sys` crate does not support nettle 4.x, so i am looking forward to this change.

potential patch
```diff
diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
index d638ee8bf32f..fb365af521e2 100644
--- a/pkgs/by-name/rp/rpm-sequoia/package.nix
+++ b/pkgs/by-name/rp/rpm-sequoia/package.nix
@@ -2,11 +2,10 @@
   stdenv,
   fetchFromGitHub,
   lib,
-  nettle,
+  openssl,
   nix-update-script,
   rustPlatform,
   pkg-config,
-  runCommand,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,7 +30,12 @@ rustPlatform.buildRustPackage rec {
     rustPlatform.bindgenHook
   ];
 
-  propagatedBuildInputs = [ nettle ];
+  buildInputs = [ openssl ];
+
+  buildNoDefaultFeatures = true; # default features builds nettle-sys
+  buildFeatures = [
+    "crypto-openssl"
+  ];
 
   # Tests will parse the symbols, on darwin we have two issues:
   # - library name is hardcoded to librpm_sequoia.so
@@ -43,8 +47,13 @@ rustPlatform.buildRustPackage rec {
     "dev"
   ];
 
-  # Ensure the generated .pc file gets the correct prefix
-  env.PREFIX = placeholder "out";
+  env = {
+    # Ensure the generated .pc file gets the correct prefix
+    PREFIX = placeholder "out";
+    # https://github.com/rpm-software-management/rpm-sequoia/blob/8e0b76e1e75c83d7d8e6f38976b0c83b52ebe7ee/tests/symbols.rs#L12-L15
+    # unit tests by default re-invoke `cargo build`, which ignores nixpkgs custom build flags (such as using openssl instead of nettle backend)
+    TEST_DONT_BUILD_LIB = true;
+  };
 
   # Install extra files, the same as this is done on fedora:
   # https://src.fedoraproject.org/rpms/rust-rpm-sequoia/blob/f41/f/rust-rpm-sequoia.spec#_81

```
Edit: opened https://github.com/NixOS/nixpkgs/pull/599247 for that

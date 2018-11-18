From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: fixing a compilation error in some crates
Date: Sun, 18 Nov 2018 00:16:46 +0000
Message-ID: <50452.c439657392@nixpkgs.nixlore.dev>
In-Reply-To: <50452@nixpkgs.nixlore.dev>
References: <50452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50452#issuecomment-439657392
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this failure myself when using `proc_macro2` as well; here was my patch, after I reverse-engineered the failure back to `RUSTC`:

```diff
diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index 37fef2abd77..0be77fb4c0a 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, echo_build_heading, noisily, makeDeps }:
+{ lib, stdenv, which, echo_build_heading, noisily, makeDeps }:
 { build, buildDependencies, colors, completeBuildDeps, completeDeps, crateAuthors, crateFeatures, crateName, crateVersion, extraLinkFlags, libName, libPath, release, target_os, verbose, workspace_member }:
 let version_ = lib.splitString "-" crateVersion;
     versionPre = if lib.tail version_ == [] then "" else builtins.elemAt version_ 1;
@@ -61,6 +61,8 @@ in ''
   export CARGO_CFG_TARGET_POINTER_WIDTH=${toString stdenv.hostPlatform.parsed.cpu.bits}
   export CARGO_CFG_TARGET_VENDOR=${stdenv.hostPlatform.parsed.vendor.name}

+  export RUSTC=$(${which}/bin/which rustc)
+  export RUSTDOC=$(${which}/bin/which rustdoc)
   export CARGO_MANIFEST_DIR="."
   export DEBUG="${toString (!release)}"
   export OPT_LEVEL="${toString optLevel}"
diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index ec11472bbae..ac790b0b62f 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -4,7 +4,7 @@
 # This can be useful for deploying packages with NixOps, and to share
 # binary dependencies between projects.

-{ lib, stdenv, defaultCrateOverrides, fetchCrate, rustc }:
+{ lib, stdenv, which, defaultCrateOverrides, fetchCrate, rustc }:

 let
     # This doesn't appear to be officially documented anywhere yet.
@@ -53,7 +53,7 @@ let
       }
     '';

-    configureCrate = import ./configure-crate.nix { inherit lib stdenv echo_build_heading noisily makeDeps; };
+    configureCrate = import ./configure-crate.nix { inherit lib stdenv which echo_build_heading noisily makeDeps; };
     buildCrate = import ./build-crate.nix { inherit lib stdenv echo_build_heading noisily makeDeps; };
     installCrate = import ./install-crate.nix;
```

i.e. I set the absolute path.

I think not setting the absolute path is also just fine.

In general a test case would be nice, though, but I don't think we should hold this up for that? `proc-macro2` is used quite widely through some indirect dependencies, so I think this is generally OK, and overall this change is relatively minor. I'd like to see this land soon (so I can eliminate some in-tree patches)

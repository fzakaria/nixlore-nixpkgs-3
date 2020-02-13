From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust Application Migration to fetchCargoTarball Implementation
Date: Thu, 13 Feb 2020 03:27:51 +0000
Message-ID: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What
We are making general infrastructure improvements to the cargo fetcher used to
produce the vendor package in Rust applications. This should not materially
change behavior, but will change the `cargoSha256`, so this is being rolled out
carefully to avoid disruption and merge conflicts.

## Motivation
Currently `fetchcargo` will pull all of the cargo vendor deps into a
`attr.cargoDeps` package with a recursive sha256 hash. We are migrating to a new
implementation that will compress the cargoDeps into a tar.gz archive that gets
unpacked at the start of the build. This has been implemented and merged in
#78501

The new implementation has several advantages:

1. It takes up significantly less space on disk in-between builds in the nix store.

2. It plays nicely with hashed mirrors like tarballs.nixos.org, which only
   substitute --flat hashes on single files (not recursive directory hashes).
   This is important for internal reproducibility and air-gapped builders.

3. It's significantly faster with distributed builders, because in that scenario
   the actual full src package is copied back and forth (unlike with a binary cache,
   where it's compressed). This can be very slow.

4. It's consistent with how simple fetchurl src derivations work.

5. It provides a stronger abstraction between input src-package and output
   package, e.g., it's harder to accidentally depend on the src derivation at
   runtime by referencing something like ${src}/etc/index.html. Moreover, in the
   store it's harder to get confused with something that is just there as a
   build-time dependency directory vs. an actual runtime package directory,
   since the build-time src dependencies are flat tarballs.

6. It ensures that if a `patchPhase` makes modifications to the `src`, the
   build/install must reference the patched sources in the build directory,
   rather than the original input src package. This prevents issues like #79575

## Additional Improvements
Changes to the `fetchcargo.nix` behavior that cause changes to the `cargoSha256`
are somewhat disruptive, so historically we've added conditionals to provide
backwards compatibility. We've now accumulated enough of these that it makes
sense to do a clean sweep updating hashes, and delete the conditionals in the
fetcher to simplify maintenance and implementation complexity. These
conditionals are:

1. When cargo vendors dependencies, it generates a config. Previously, we were
   hard-coding our own config, but this fails if there are git dependencies. We
   have conditional logic to sometimes copy the vendored cargo config in, and
   sometimes not.

2. When users update the src package, they may forget to update the
   `cargoSha256`. We have an opt-in conditional flag to add the `Cargo.lock`
   into the vendor dir for inspection and compare at build-time, which catches
   this mistake; but it defaults to false.

We will bring both of these features in as defaults in the new
`fetchCargoTarball` implementation.

## Migration Plan and Current Status

1. (DONE in #78501) Implement `fetchCargoTarball` as a separate, clean fetcher
   implementation along-side `fetchcargo`. Rename `verifyCargoDeps` (default
   false) to `legacyCargoFetcher` (default true), which switches the fetcher
   implementation used. Replace `verifyCargoDeps = true;` with
   `legacyCargoFetcher = false;` in Rust applications.

2. (DONE in #79978) Send a treewide Rust PR that sets `legacyCargoFetcher = true;` in all Rust
   applications not using this (which is ~200 of them), with a note to
   maintainers to delete if updating the package. Change the default in
   `buildRustPackage` to false.

3. (ABANDONED) Backport both (1) and (2) to 20.03 so that other Rust backports can be done without issue.  Note: per discussion below, we're not going to do this, and instead will just have maintainers re-compute the cargoSha256 when backporting Rust applications to 20.03. This will give it time to incubate and then sweep for 20.09.

4. (DONE) Go through all Rust src packages deleting the `legacyCargoFetcher = false;`
   line and re-computing the `cargoSha256`, merging as we go.

5. (DONE in #82901) Delete the `fetchcargo.nix` implementation entirely and all conditionals around it. Update the manual accordingly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79975

From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sequoia-chameleon-gnupg
Date: Fri, 25 Dec 2026 13:22:10 +0000
Message-ID: <607215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607215
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

install sequoia-chameleon-gnupg

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357983011

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dmb7qdipr0i7a2v0dapgz9khaphslqvh-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/sequoia-chameleon-gnupg-0.13.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[92m   Compiling[0m proc-macro2 v1.0.93
[1m[92m   Compiling[0m unicode-ident v1.0.15
[1m[92m   Compiling[0m libc v0.2.169
[1m[92m   Compiling[0m autocfg v1.4.0
[1m[92m   Compiling[0m cfg-if v1.0.0
[1m[92m   Compiling[0m pkg-config v0.3.31
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m version_check v0.9.5
[1m[92m   Compiling[0m memchr v2.7.4
[1m[92m   Compiling[0m cc v1.2.10
[1m[92m   Compiling[0m once_cell v1.20.2
[1m[92m   Compiling[0m stable_deref_trait v1.2.0
[1m[92m   Compiling[0m smallvec v1.13.2
[1m[92m   Compiling[0m pin-project-lite v0.2.16
[1m[92m   Compiling[0m lock_api v0.4.12
[1m[92m   Compiling[0m parking_lot_core v0.9.10
[1m[92m   Compiling[0m quote v1.0.38
[1m[92m   Compiling[0m futures-core v0.3.31
[1m[92m   Compiling[0m slab v0.4.9
[1m[92m   Compiling[0m typenum v1.17.0
[1m[92m   Compiling[0m regex-syntax v0.8.5
[1m[92m   Compiling[0m syn v2.0.96
[1m[92m   Compiling[0m thiserror v1.0.69
[1m[92m   Compiling[0m futures-sink v0.3.31
[1m[92m   Compiling[0m either v1.13.0
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m futures-io v0.3.31
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m litemap v0.7.4
[1m[92m   Compiling[0m getrandom v0.2.15
[1m[92m   Compiling[0m bytes v1.9.0
[1m[92m   Compiling[0m bitflags v2.8.0
[1m[92m   Compiling[0m writeable v0.5.5
[1m[92m   Compiling[0m futures-channel v0.3.31
[1m[92m   Compiling[0m byteorder v1.5.0
[1m[92m   Compiling[0m futures-task v0.3.31
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m dirs-sys-next v0.1.2
[1m[92m   Compiling[0m crunchy v0.2.3
[1m[92m   Compiling[0m icu_locid_transform_data v1.5.0
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m regex-automata v0.4.9
[1m[92m   Compiling[0m dirs-next v2.0.0
[1m[92m   Compiling[0m socket2 v0.5.8
[1m[92m   Compiling[0m mio v1.0.3
[1m[92m   Compiling[0m signal-hook-registry v1.4.2
[1m[92m   Compiling[0m equivalent v1.0.1
[1m[92m   Compiling[0m hashbrown v0.15.2
[1m[92m   Compiling[0m glob v0.3.2
[1m[92m   Compiling[0m siphasher v0.3.11
[1m[92m   Compiling[0m icu_properties_data v1.5.0
[1m[92m   Compiling[0m tiny-keccak v2.0.2
[1m[92m   Compiling[0m phf_shared v0.10.0
[1m[92m   Compiling[0m parking_lot v0.12.3
[1m[92m   Compiling[0m term v0.7.0
[1m[92m   Compiling[0m indexmap v2.7.1
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m clang-sys v1.8.1
[1m[92m   Compiling[0m bit-vec v0.6.3
[1m[92m   Compiling[0m utf16_iter v1.0.5
[1m[92m   Compiling[0m fixedbitset v0.4.2
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m log v0.4.25
[1m[92m   Compiling[0m icu_normalizer_data v1.5.0
[1m[92m   Compiling[0m precomputed-hash v0.1.1
[1m[92m   Compiling[0m new_debug_unreachable v1.0.6
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m subtle v2.6.1
[1m[92m   Compiling[0m write16 v1.0.0
[1m[92m   Compiling[0m string_cache v0.8.7
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m ena v0.14.3
[1m[92m   Compiling[0m bit-set v0.5.3
[1m[92m   Compiling[0m petgraph v0.6.5
[1m[92m   Compiling[0m ascii-canvas v3.0.0
[1m[92m   Compiling[0m crypto-common v0.1.6
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m regex v1.11.1
[1m[92m   Compiling[0m itertools v0.11.0
[1m[92m   Compiling[0m rustix v0.38.44
[1m[92m   Compiling[0m lalrpop-util v0.20.2
[1m[92m   Compiling[0m synstructure v0.13.1
[1m[92m   Compiling[0m unicode-xid v0.2.6
[1m[92m   Compiling[0m minimal-lexical v0.2.1
[1m[92m   Compiling[0m anyhow v1.0.95
[1m[92m   Compiling[0m nom v7.1.3
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m openssl-sys v0.9.104
[1m[92m   Compiling[0m libloading v0.8.6
[1m[92m   Compiling[0m linux-raw-sys v0.4.15
[1m[92m   Compiling[0m lalrpop v0.20.2
[1m[92m   Compiling[0m bindgen v0.70.1
[1m[92m   Compiling[0m itertools v0.13.0
[1m[92m   Compiling[0m rustc-hash v1.1.0
[1m[92m   Compiling[0m fastrand v2.3.0
[1m[92m   Compiling[0m bzip2-sys v0.1.11+1.0.8
[1m[92m   Compiling[0m cpufeatures v0.2.17
[1m[92m   Compiling[0m crossbeam-utils v0.8.21
[1m[92m   Compiling[0m itoa v1.0.14
[1m[92m   Compiling[0m tracing-core v0.1.33
[1m[92m   Compiling[0m cexpr v0.6.0
[1m[92m   Compiling[0m tempfile v3.15.0
[1m[92m   Compiling[0m sha1collisiondetection v0.3.4
[1m[92m   Compiling[0m zerofrom-derive v0.1.5
[1m[92m   Compiling[0m yoke-derive v0.7.5
[1m[92m   Compiling[0m zerovec-derive v0.10.3
[1m[92m   Compiling[0m displaydoc v0.2.5
[1m[92m   Compiling[0m thiserror-impl v1.0.69
[1m[92m   Compiling[0m futures-macro v0.3.31
[1m[92m   Compiling[0m icu_provider_macros v1.5.0
[1m[92m   Compiling[0m zerofrom v0.1.5
[1m[92m   Compiling[0m yoke v0.7.5
[1m[92m   Compiling[0m zerovec v0.10.4
[1m[92m   Compiling[0m zerocopy-derive v0.7.35
[1m[92m   Compiling[0m tokio-macros v2.5.0
[1m[92m   Compiling[0m tracing-attributes v0.1.28
[1m[92m   Compiling[0m futures-util v0.3.31
[1m[92m   Compiling[0m tinystr v0.7.6
[1m[92m   Compiling[0m icu_collections v1.5.0
[1m[92m   Compiling[0m zerocopy v0.7.35
[1m[92m   Compiling[0m tokio v1.43.0
[1m[92m   Compiling[0m icu_locid v1.5.0
[1m[92m   Compiling[0m percent-encoding v2.3.1
[1m[92m   Compiling[0m adler2 v2.0.0
[1m[92m   Compiling[0m icu_provider v1.5.0
[1m[92m   Compiling[0m icu_locid_transform v1.5.0
[1m[92m   Compiling[0m openssl v0.10.69
[1m[92m   Compiling[0m foreign-types-shared v0.1.1
[1m[92m   Compiling[0m foreign-types v0.3.2
[1m[92m   Compiling[0m tracing v0.1.41
[1m[92m   Compiling[0m icu_properties v1.5.1
[1m[92m   Compiling[0m miniz_oxide v0.8.3
[1m[92m   Compiling[0m form_urlencoded v1.2.1
[1m[92m   Compiling[0m ppv-lite86 v0.2.20
[1m[92m   Compiling[0m openssl-macros v0.1.1
[1m[92m   Compiling[0m aho-corasick v1.1.3
[1m[92m   Compiling[0m crc32fast v1.4.2
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m base64ct v1.6.0
[1m[92m   Compiling[0m tokio-util v0.7.13
[1m[92m   Compiling[0m icu_normalizer v1.5.0
[1m[92m   Compiling[0m nettle-sys v2.3.1
[1m[92m   Compiling[0m idna_adapter v1.2.0
[1m[92m   Compiling[0m idna v1.0.3
[1m[92m   Compiling[0m password-hash v0.5.0
[1m[91merror[E0080][0m[1m: attempt to compute `1_usize - 40_usize`, which would overflow[0m
 [1m[94m--> [0m/build/source/target/x86_64-unknown-linux-gnu/release/build/nettle-sys/823ae2f8706161a8/out/bindings.rs:3:248065
  [1m[94m|[0m
[1m[94m3[0m [1m[94m|[0m [1m[94m...[0mf rsa_public_key"] [:: std :: mem :: size_of :: < rsa_public_key > () - 40usize] ; ["Alignment of rsa_public_key"] [:: std :: mem [1m[94m...[0m
  [1m[94m|[0m                        [1m[91m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m [1m[91mevaluation of `_` failed here[0m

[1m[91merror[E0080][0m[1m: attempt to compute `1_usize - 104_usize`, which would overflow[0m
 [1m[94m--> [0m/build/source/target/x86_64-unknown-linux-gnu/release/build/nettle-sys/823ae2f8706161a8/out/bindings.rs:3:248440
  [1m[94m|[0m
[1m[94m3[0m [1m[94m|[0m [1m[94m...[0mrsa_private_key"] [:: std :: mem :: size_of :: < rsa_private_key > () - 104usize] ; ["Alignment of rsa_private_key"] [:: std :: me[1m[94m...[0m
  [1m[94m|[0m                       [1m[91m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m [1m[91mevaluation of `_` failed here[0m

[1m[91merror[E0080][0m[1m: attempt to compute `1_usize - 72_usize`, which would overflow[0m
 [1m[94m--> [0m/build/source/target/x86_64-unknown-linux-gnu/release/build/nettle-sys/823ae2f8706161a8/out/bindings.rs:3:264455
  [1m[94m|[0m
[1m[94m3[0m [1m[94m|[0m [1m[94m...[0m of sexp_iterator"] [:: std :: mem :: size_of :: < sexp_iterator > () - 72usize] ; ["Alignment of sexp_iterator"] [:: std :: mem :[1m[94m...[0m
  [1m[94m|[0m                         [1m[91m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m [1m[91mevaluation of `_` failed here[0m

[1mFor more information about this error, try `rustc --explain E0080`.[0m
[1m[91merror[0m: could not compile `nettle-sys` (lib) due to 3 previous errors
[1m[33mwarning[0m: build failed, waiting for other jobs to finish...
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@NickCao

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607215

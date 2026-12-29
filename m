From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sequoia-sq
Date: Tue, 29 Dec 2026 00:38:57 +0000
Message-ID: <608749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608749
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

install it

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357983009

### Relevant log output
```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sihy3wj6r0h886lqp1r2mmckk84ddi0z-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/sequoia-sq-1.5.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[92m   Compiling[0m libc v0.2.190
[1m[92m   Compiling[0m proc-macro2 v1.0.107
[1m[92m   Compiling[0m quote v1.0.47
[1m[92m   Compiling[0m unicode-ident v1.0.26
[1m[92m   Compiling[0m portable-atomic v1.15.0
[1m[92m   Compiling[0m pkg-config v0.3.34
[1m[92m   Compiling[0m cfg-if v1.0.5
[1m[92m   Compiling[0m shlex v2.0.1
[1m[92m   Compiling[0m find-msvc-tools v0.1.14
[1m[92m   Compiling[0m memchr v2.8.3
[1m[92m   Compiling[0m version_check v0.9.5
[1m[92m   Compiling[0m rustix v1.1.5
[1m[92m   Compiling[0m getrandom v0.4.3
[1m[92m   Compiling[0m smallvec v1.16.2
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m bitflags v2.13.2
[1m[92m   Compiling[0m either v1.18.0
[1m[92m   Compiling[0m critical-section v1.2.0
[1m[92m   Compiling[0m aho-corasick v1.1.5
[1m[92m   Compiling[0m parking_lot_core v0.9.12
[1m[92m   Compiling[0m regex-syntax v0.8.11
[1m[92m   Compiling[0m subtle v2.6.1
[1m[92m   Compiling[0m typenum v1.20.1
[1m[92m   Compiling[0m syn v3.0.6
[1m[92m   Compiling[0m once_cell v1.21.4
[1m[92m   Compiling[0m icu_properties_data v2.1.2
[1m[92m   Compiling[0m icu_normalizer_data v2.1.1
[1m[92m   Compiling[0m foldhash v0.2.0
[1m[92m   Compiling[0m jobserver v0.1.35
[1m[92m   Compiling[0m equivalent v1.0.2
[1m[92m   Compiling[0m rustversion v1.0.23
[1m[92m   Compiling[0m rand_core v0.10.1
[1m[92m   Compiling[0m linux-raw-sys v0.12.1
[1m[92m   Compiling[0m hashbrown v0.17.1
[1m[92m   Compiling[0m cc v1.6.0
[1m[92m   Compiling[0m regex-automata v0.4.18
[1m[92m   Compiling[0m crypto-common v0.1.7
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m lock_api v0.4.14
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m indexmap v2.14.2
[1m[92m   Compiling[0m log v0.4.34
[1m[92m   Compiling[0m parking_lot v0.12.5
[1m[92m   Compiling[0m syn v2.0.119
[1m[92m   Compiling[0m thiserror v2.0.21
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m glob v0.3.4
[1m[92m   Compiling[0m siphasher v1.0.4
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m phf_shared v0.11.3
[1m[92m   Compiling[0m fixedbitset v0.5.7
[1m[92m   Compiling[0m clang-sys v1.9.1
[1m[92m   Compiling[0m term v1.2.1
[1m[92m   Compiling[0m bit-vec v0.8.0
[1m[92m   Compiling[0m precomputed-hash v0.1.1
[1m[92m   Compiling[0m regex v1.13.1
[1m[92m   Compiling[0m keccak v0.1.6
[1m[92m   Compiling[0m new_debug_unreachable v1.0.6
[1m[92m   Compiling[0m string_cache v0.8.9
[1m[92m   Compiling[0m sha3 v0.10.9
[1m[92m   Compiling[0m bit-set v0.8.0
[1m[92m   Compiling[0m ascii-canvas v4.0.0
[1m[92m   Compiling[0m lalrpop-util v0.22.2
[1m[92m   Compiling[0m petgraph v0.7.1
[1m[92m   Compiling[0m ena v0.14.4
[1m[92m   Compiling[0m itertools v0.14.0
[1m[92m   Compiling[0m unicode-xid v0.2.6
[1m[92m   Compiling[0m minimal-lexical v0.2.1
[1m[92m   Compiling[0m fastrand v2.5.0
[1m[92m   Compiling[0m libloading v0.8.9
[1m[92m   Compiling[0m nom v7.1.3
[1m[92m   Compiling[0m tempfile v3.27.0
[1m[92m   Compiling[0m synstructure v0.14.0
[1m[92m   Compiling[0m anyhow v1.0.104
[1m[92m   Compiling[0m bindgen v0.72.1
[1m[92m   Compiling[0m itertools v0.13.0
[1m[92m   Compiling[0m rustc-hash v2.1.3
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m lalrpop v0.22.2
[1m[92m   Compiling[0m crc32fast v1.5.2
[1m[92m   Compiling[0m serde_core v1.0.229
[1m[92m   Compiling[0m cmake v0.1.58
[1m[92m   Compiling[0m fs_extra v1.3.0
[1m[92m   Compiling[0m cexpr v0.6.0
[1m[92m   Compiling[0m dunce v1.0.5
[1m[92m   Compiling[0m sha1collisiondetection v0.3.4
[1m[92m   Compiling[0m stable_deref_trait v1.2.1
[1m[92m   Compiling[0m aws-lc-sys v0.47.0
[1m[92m   Compiling[0m crossbeam-utils v0.8.23
[1m[92m   Compiling[0m autocfg v1.5.1
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m zerofrom-derive v0.1.8
[1m[92m   Compiling[0m yoke-derive v0.8.4
[1m[92m   Compiling[0m zerovec-derive v0.11.6
[1m[92m   Compiling[0m displaydoc v0.2.7
[1m[92m   Compiling[0m futures-macro v0.3.34
[1m[92m   Compiling[0m tokio-macros v2.7.2
[1m[92m   Compiling[0m thiserror-impl v2.0.21
[1m[92m   Compiling[0m aws-lc-rs v1.19.0
[1m[92m   Compiling[0m zerofrom v0.1.8
[1m[92m   Compiling[0m yoke v0.8.3
[1m[92m   Compiling[0m pin-project-lite v0.2.17
[1m[92m   Compiling[0m zerovec v0.11.8
[1m[92m   Compiling[0m futures-core v0.3.34
[1m[92m   Compiling[0m serde v1.0.229
[1m[92m   Compiling[0m litemap v0.8.3
[1m[92m   Compiling[0m tinystr v0.8.4
[1m[92m   Compiling[0m writeable v0.6.4
[1m[92m   Compiling[0m potential_utf v0.1.6
[1m[92m   Compiling[0m zerotrie v0.2.5
[1m[92m   Compiling[0m serde_derive v1.0.229
[1m[92m   Compiling[0m icu_locale_core v2.1.1
[1m[92m   Compiling[0m crossbeam-epoch v0.9.21
[1m[92m   Compiling[0m futures-sink v0.3.34
[1m[92m   Compiling[0m icu_collections v2.1.1
[1m[92m   Compiling[0m bytes v1.12.1
[1m[92m   Compiling[0m futures-io v0.3.34
[1m[92m   Compiling[0m icu_provider v2.1.1
[1m[92m   Compiling[0m slab v0.4.12
[1m[92m   Compiling[0m icu_normalizer v2.1.1
[1m[92m   Compiling[0m icu_properties v2.1.2
[1m[92m   Compiling[0m futures-channel v0.3.34
[1m[92m   Compiling[0m socket2 v0.6.5
[1m[92m   Compiling[0m mio v1.2.4
[1m[92m   Compiling[0m futures-task v0.3.34
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m futures-util v0.3.34
[1m[92m   Compiling[0m tokio v1.54.1
[1m[92m   Compiling[0m idna_adapter v1.2.1
[1m[92m   Compiling[0m idna v1.1.0
[1m[92m   Compiling[0m nettle-sys v2.3.2
[1m[92m   Compiling[0m capnp v0.25.6
[1m[92m   Compiling[0m capnpc v0.25.3
[1m[92m   Compiling[0m async-trait v0.1.92
[1m[92m   Compiling[0m crossbeam-deque v0.8.8
[1m[92m   Compiling[0m adler2 v2.0.1
[1m[92m   Compiling[0m simd-adler32 v0.3.10
[1m[92m   Compiling[0m rustls v0.23.46
[1m[92m   Compiling[0m httparse v1.10.1
[1m[92m   Compiling[0m cpufeatures v0.2.17
[1m[92m   Compiling[0m miniz_oxide v0.9.1
[1m[92m   Compiling[0m generic-array v1.4.5
[1m[92m   Compiling[0m base64ct v1.8.3
[1m[92m   Compiling[0m sequoia-openpgp v2.5.0
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m option-ext v0.2.0
[1m[92m   Compiling[0m libbz2-rs-sys v0.2.5
[1m[92m   Compiling[0m bzip2 v0.6.1
[1m[92m   Compiling[0m password-hash v0.5.0
[1m[92m   Compiling[0m flate2 v1.1.10
[1m[92m   Compiling[0m blake2 v0.10.6
[1m[92m   Compiling[0m zeroize v1.9.0
[1m[92m   Compiling[0m argon2 v0.5.3
[1m[92m   Compiling[0m buffered-reader v1.4.1
[1m[92m   Compiling[0m nettle v7.5.0
[1m[92m   Compiling[0m base64 v0.22.1
[1m[92m   Compiling[0m memsec v0.7.0
[1m[92m   Compiling[0m dyn-clone v1.0.20
[1m[92m   Compiling[0m percent-encoding v2.3.2
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m xxhash-rust v0.8.19
[1m[92m   Compiling[0m libsqlite3-sys v0.38.2
[1m[92m   Compiling[0m rustls-pki-types v1.15.1
[1m[92m   Compiling[0m sequoia-ipc v0.36.1
[1m[92m   Compiling[0m rayon-core v1.13.0
[1m[92m   Compiling[0m untrusted v0.7.1
[1m[92m   Compiling[0m sequoia-keystore-backend v0.7.0
[1m[92m   Compiling[0m array-const-fn-init v0.1.1
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m anstyle-parse v1.0.0
[1m[92m   Compiling[0m dirs-sys v0.5.0
[1m[92m   Compiling[0m tokio-util v0.7.19
[1m[92m   Compiling[0m tracing-core v0.1.36
[1m[92m   Compiling[0m is_terminal_polyfill v1.70.2
[1m[92m   Compiling[0m anstyle v1.0.14
[1m[92m   Compiling[0m anstyle-query v1.1.5
[1m[92m   Compiling[0m colorchoice v1.0.5
[1m[92m   Compiling[0m itoa v1.0.18
[1m[92m   Compiling[0m anstream v1.0.0
[1m[92m   Compiling[0m http v1.5.0
[1m[92m   Compiling[0m tracing v0.1.44
[1m[92m   Compiling[0m form_urlencoded v1.2.3
[1m[92m   Compiling[0m sequoia-gpg-agent v0.6.2
[1m[92m   Compiling[0m thiserror v1.0.69
[1m[92m   Compiling[0m url v2.5.9
[1m[92m   Compiling[0m ipnet v2.12.2
[1m[92m   Compiling[0m futures-executor v0.3.34
[1m[92m   Compiling[0m futures v0.3.34
[1m[92m   Compiling[0m http-body v1.1.0
[1m[92m   Compiling[0m dirs v6.0.0
[1m[92m   Compiling[0m thiserror-impl v1.0.69
[1m[92m   Compiling[0m rustix v0.38.44
[1m[92m   Compiling[0m sequoia-cert-store v0.7.6
[1m[92m   Compiling[0m untrusted v0.9.0
[1m[92m   Compiling[0m rustls-webpki v0.103.17
[1m[92m   Compiling[0m crossbeam-channel v0.5.17
[1m[92m   Compiling[0m jiff-core v0.1.1
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m heck v0.5.0
[1m[92m   Compiling[0m powerfmt v0.2.1
[1m[92m   Compiling[0m iana-time-zone v0.1.65
[1m[92m   Compiling[0m tower-service v0.3.3
[1m[92m   Compiling[0m cpufeatures v0.3.1
[1m[92m   Compiling[0m try-lock v0.2.5
[1m[92m   Compiling[0m atomic-waker v1.1.2
[1m[92m   Compiling[0m h2 v0.4.19
[1m[92m   Compiling[0m jiff v0.2.37
[1m[92m   Compiling[0m want v0.3.2
[1m[92m   Compiling[0m chacha20 v0.10.2
[1m[92m   Compiling[0m chrono v0.4.45
[1m[92m   Compiling[0m deranged v0.5.8
[1m[92m   Compiling[0m clap_derive v4.6.7
[1m[92m   Compiling[0m sha2 v0.10.9
[1m[92m   Compiling[0m sequoia-keystore v0.7.2
[1m[92m   Compiling[0m capnp-futures v0.25.2
[1m[92m   Compiling[0m env_filter v2.0.0
[1m[92m   Compiling[0m fd-lock v4.0.4
[1m[92m   Compiling[0m paste v1.0.15
[1m[92m   Compiling[0m sequoia-policy-config v0.8.2
[1m[92m   Compiling[0m sequoia-wot v0.15.3
[1m[92m   Compiling[0m num-conv v0.1.0
[1m[92m   Compiling[0m time-core v0.1.7
[1m[92m   Compiling[0m time v0.3.45
[1m[92m   Compiling[0m openpgp-cert-d v0.3.5
[1m[92m   Compiling[0m env_logger v0.11.11
[1m[92m   Compiling[0m capnp-rpc v0.25.1
[1m[92m   Compiling[0m hyper v1.11.1
[1m[92m   Compiling[0m rand v0.10.4
[1m[92m   Compiling[0m prefix-trie v0.10.2
[1m[92m   Compiling[0m dirs v7.0.0
[1m[92m   Compiling[0m sync_wrapper v1.0.2
[1m[92m   Compiling[0m terminal_size v0.4.4
[1m[92m   Compiling[0m fs2 v0.4.3
[1m[92m   Compiling[0m tower-layer v0.3.3
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m tinyvec v1.13.3
[1m[92m   Compiling[0m clap_lex v1.1.1
[1m[92m   Compiling[0m base64 v0.23.1
[1m[92m   Compiling[0m linked-hash-map v0.5.6
[1m[92m   Compiling[0m data-encoding v2.11.1
[1m[92m   Compiling[0m openssl-probe v0.2.1
[1m[92m   Compiling[0m lru-cache v0.1.2
[1m[92m   Compiling[0m rustls-native-certs v0.8.5
[1m[92m   Compiling[0m hyper-util v0.1.21
[1m[92m   Compiling[0m hickory-proto v0.26.4
[1m[92m   Compiling[0m clap_builder v4.6.7
[1m[92m   Compiling[0m tower v0.5.3
[1m[92m   Compiling[0m tokio-rustls v0.26.6
[1m[92m   Compiling[0m crossbeam-queue v0.3.14
[1m[92m   Compiling[0m dirs-sys v0.4.1
[1m[92m   Compiling[0m async-generic v1.1.2
[1m[92m   Compiling[0m hashlink v0.12.2
[1m[92m   Compiling[0m uuid v1.26.1
[1m[92m   Compiling[0m winnow v1.0.4
[1m[92m   Compiling[0m stfu8 v0.2.7
[1m[92m   Compiling[0m tagptr v0.2.0
[1m[92m   Compiling[0m fallible-iterator v0.3.0
[1m[92m   Compiling[0m fallible-streaming-iterator v0.1.9
[1m[92m   Compiling[0m moka v0.12.16
[1m[92m   Compiling[0m rusqlite v0.40.2
[1m[92m   Compiling[0m toml_parser v1.1.3+spec-1.1.0
[1m[92m   Compiling[0m directories v5.0.1
[1m[92m   Compiling[0m crossbeam v0.8.5
[1m[92m   Compiling[0m hyper-rustls v0.27.10
[1m[92m   Compiling[0m rayon v1.12.0
[1m[92m   Compiling[0m clap v4.6.7
[1m[92m   Compiling[0m hickory-net v0.26.4
[1m[92m   Compiling[0m tower-http v0.6.11
[1m[92m   Compiling[0m rustls-platform-verifier v0.7.1
[1m[92m   Compiling[0m http-body-util v0.1.5
[1m[92m   Compiling[0m toml_datetime v1.1.1+spec-1.1.0
[1m[92m   Compiling[0m serde_spanned v1.1.1
[1m[92m   Compiling[0m gethostname v1.1.0
[1m[92m   Compiling[0m num_cpus v1.17.0
[1m[92m   Compiling[0m encoding_rs v0.8.35
[1m[92m   Compiling[0m toml_writer v1.1.2+spec-1.1.0
[1m[92m   Compiling[0m mime v0.3.17
[1m[92m   Compiling[0m linux-raw-sys v0.4.15
[1m[92m   Compiling[0m resolv-conf v0.7.6
[1m[92m   Compiling[0m hickory-resolver v0.26.4
[1m[92m   Compiling[0m reqwest v0.13.5
[1m[92m   Compiling[0m toml v1.1.6+spec-1.1.0
[1m[92m   Compiling[0m sequoia-keystore-gpg-agent v0.5.0
[1m[92m   Compiling[0m sequoia-directories v0.1.0
[1m[92m   Compiling[0m sequoia-keystore-softkeys v0.7.3
[1m[92m   Compiling[0m unicode-linebreak v0.1.5
[1m[92m   Compiling[0m unicode-width v0.2.2
[1m[92m   Compiling[0m z-base-32 v0.1.5
[1m[92m   Compiling[0m winnow v0.7.15
[1m[92m   Compiling[0m toml_datetime v0.6.11
[1m[92m   Compiling[0m toml_write v0.1.2
[1m[92m   Compiling[0m smawk v0.3.3
[1m[92m   Compiling[0m textwrap v0.16.2
[1m[92m   Compiling[0m toml_edit v0.22.27
[1m[92m   Compiling[0m sequoia-net v0.32.0
[1m[92m   Compiling[0m gethostname v0.5.0
[1m[92m   Compiling[0m sequoia-autocrypt v0.26.0
[1m[92m   Compiling[0m filetime v0.2.29
[1m[92m   Compiling[0m humantime v2.4.0
[1m[92m   Compiling[0m roff v0.2.2
[1m[92m   Compiling[0m sequoia-man v0.3.2
[1m[92m   Compiling[0m sqz v0.2.0 (/build/source/lib)
[1m[92m   Compiling[0m clap_complete v4.6.11
[1m[92m   Compiling[0m sequoia-sq v1.5.1 (/build/source/tool)
[1m[92m   Compiling[0m console v0.16.6
[1m[92m   Compiling[0m rtoolbox v0.0.6
[1m[92m   Compiling[0m unit-prefix v0.5.2
[1m[92m   Compiling[0m indicatif v0.18.6
[1m[33mwarning[0m: sequoia-sq@1.5.1: shell completions written to target/shell-completions
[1m[33mwarning[0m: sequoia-sq@1.5.1: man pages written to target/man-pages
[1m[92m   Compiling[0m rpassword v7.5.4
[1m[92m   Compiling[0m termcolor v1.4.1
[1m[92m    Finished[0m `release` profile [optimized + debuginfo] target(s) in 6m 32s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 6 minutes 34 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 8 --profile release --target x86_64-unknown-linux-gnu --offline --
[1m[92m   Compiling[0m sequoia-openpgp v2.5.0
[1m[92m   Compiling[0m regex-automata v0.4.18
[1m[92m   Compiling[0m predicates-core v1.0.10
[1m[92m   Compiling[0m float-cmp v0.10.0
[1m[92m   Compiling[0m normalize-line-endings v0.3.0
[1m[92m   Compiling[0m assert_cmd v2.2.2
[1m[92m   Compiling[0m termtree v0.5.1
[1m[92m   Compiling[0m difflib v0.4.0
[1m[92m   Compiling[0m wait-timeout v0.2.1
[1m[92m   Compiling[0m predicates-tree v1.0.13
[1m[92m   Compiling[0m regex v1.13.1
[1m[92m   Compiling[0m lalrpop-util v0.22.2
[1m[92m   Compiling[0m bstr v1.13.1
[1m[92m   Compiling[0m env_filter v2.0.0
[1m[92m   Compiling[0m env_logger v0.11.11
[1m[92m   Compiling[0m predicates v3.1.4
[1m[92m   Compiling[0m sequoia-ipc v0.36.1
[1m[92m   Compiling[0m sequoia-keystore-backend v0.7.0
[1m[92m   Compiling[0m sequoia-cert-store v0.7.6
[1m[92m   Compiling[0m sequoia-net v0.32.0
[1m[92m   Compiling[0m sequoia-policy-config v0.8.2
[1m[92m   Compiling[0m sequoia-autocrypt v0.26.0
[1m[92m   Compiling[0m sequoia-keystore-softkeys v0.7.3
[1m[92m   Compiling[0m sequoia-gpg-agent v0.6.2
[1m[92m   Compiling[0m sequoia-keystore-gpg-agent v0.5.0
[1m[92m   Compiling[0m sequoia-wot v0.15.3
[1m[92m   Compiling[0m sequoia-keystore v0.7.2
[1m[92m   Compiling[0m sqz v0.2.0 (/build/source/lib)
[1m[92m   Compiling[0m sequoia-sq v1.5.1 (/build/source/tool)
[1m[33mwarning[0m: sequoia-sq@1.5.1: shell completions written to target/shell-completions
[1m[33mwarning[0m: sequoia-sq@1.5.1: man pages written to target/man-pages
[1m[33mwarning[0m[1m: use of deprecated method `tempfile::TempDir::into_path`: use TempDir::keep()[0m
   [1m[94m--> [0mtool/tests/integration/common.rs:692:37
    [1m[94m|[0m
[1m[94m692[0m [1m[94m|[0m                     let path = base.into_path();
    [1m[94m|[0m                                     [1m[33m^^^^^^^^^[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mnote[0m: `#[warn(deprecated)]` on by default

[1m[33mwarning[0m: `sequoia-sq` (test "integration") generated 1 warning
[1m[92m    Finished[0m `release` profile [optimized + debuginfo] target(s) in 3m 35s
[1m[92m     Running[0m unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/build/sequoia-sq/491ac2fdeda12dd8/out/sq-491ac2fdeda12dd8)

running 98 tests
test cli::cert::list::sq_cert_list ... FAILED
test cli::cert::lint::sq_cert_lint ... FAILED
test cli::config::get::sq_config_get ... FAILED
test cli::cert::export::sq_cert_export ... FAILED
test cli::cert::import::sq_cert_import ... FAILED
test cli::config::inspect::policy::sq_config_inspect_policy ... FAILED
test cli::config::inspect::paths::sq_config_inspect_paths ... FAILED
test cli::config::inspect::network::sq_config_inspect_network ... FAILED
test cli::config::template::sq_config_template ... FAILED
test cli::decrypt::sq_decrypt ... FAILED
test cli::inspect::sq_inspect ... FAILED
test cli::download::sq_download ... FAILED
test cli::encrypt::sq_encrypt ... FAILED
test cli::key::approvals::sq_key_approvals_list ... FAILED
test cli::key::delete::sq_key_delete ... FAILED
test cli::key::approvals::sq_key_approvals_update ... FAILED
test cli::key::list::sq_key_list ... FAILED
test cli::key::expire::sq_key_expire ... FAILED
test cli::key::export::sq_key_export ... FAILED
test cli::key::import::sq_key_import ... FAILED
test cli::key::generate::sq_key_generate ... FAILED
test cli::key::password::sq_key_password ... FAILED
test cli::key::rotate::sq_key_rotate ... FAILED
test cli::key::revoke::sq_key_revoke ... FAILED
test cli::key::subkey::password::sq_key_subkey_password ... FAILED
test cli::key::subkey::bind::sq_key_bind ... FAILED
test cli::key::subkey::delete::sq_key_subkey_delete ... FAILED
test cli::key::subkey::export::sq_subkey_key_export ... FAILED
test cli::key::subkey::revoke::sq_key_subkey_revoke ... FAILED
test cli::key::subkey::add::sq_key_subkey_add ... FAILED
test cli::key::subkey::expire::sq_key_subkey_expire ... FAILED
test cli::key::userid::sq_key_userid_add ... FAILED
test cli::keyring::sq_keyring_merge ... FAILED
test cli::key::userid::sq_key_userid_revoke ... FAILED
test cli::keyring::sq_keyring_filter ... FAILED
test cli::keyring::sq_keyring_list ... FAILED
test cli::keyring::sq_keyring_split ... FAILED
test cli::network::dane::sq_network_dane_generate ... FAILED
test cli::network::keyserver::sq_network_keyserver_publish ... ok
test cli::network::wkd::sq_network_wkd_publish ... FAILED
test cli::packet::dearmor::sq_packet_dearmor ... FAILED
test cli::packet::armor::sq_packet_armor ... FAILED
test cli::network::dane::sq_network_dane_search ... ok
test cli::packet::sq_packet_decrypt ... FAILED
test cli::packet::sq_packet_dump ... FAILED
test cli::network::search::sq_network_search ... ok
test cli::network::wkd::sq_network_wkd_search ... ok
test cli::network::keyserver::sq_network_keyserver_search ... ok
test cli::packet::sq_packet_join ... FAILED
test cli::packet::sq_packet_split ... FAILED
test cli::pki::authenticate::sq_pki_authenticate ... FAILED
test cli::pki::identify::sq_pki_identify ... FAILED
test cli::pki::link::sq_pki_link_authorize ... FAILED
test cli::pki::link::sq_pki_link_add ... FAILED
test cli::pki::link::sq_pki_link ... FAILED
test cli::pki::link::sq_pki_link_list ... FAILED
test cli::pki::link::sq_pki_link_retract ... FAILED
test cli::pki::path::sq_pki_path ... FAILED
test cli::pki::lookup::sq_pki_lookup ... FAILED
test cli::types::cert_designator::test::cert_designators_one ... ok
test cli::types::cert_designator::test::cert_designators_optional ... ok
test cli::types::encryption_algorithm::tests::display ... ok
test cli::types::encryption_algorithm::tests::for_encryption ... ok
test cli::types::encryption_algorithm::tests::from_str ... ok
test cli::types::key_designator::test::key_designators ... ok
test cli::types::key_designator::test::key_designators_one ... ok
test cli::types::signing_algorithm::tests::display ... ok
test cli::types::signing_algorithm::tests::for_signing ... ok
test cli::types::signing_algorithm::tests::from_str ... ok
test cli::types::cert_designator::test::cert_designators ... ok
test cli::types::userid_designator::test::userid_designators_all ... ok
test cli::types::userid_designator::test::userid_designators_one ... ok
test cli::pki::vouch::add::sq_pki_vouch_add ... FAILED
test cli::types::version::test::acceptable_if_newer_minor ... ok
test cli::types::userid_designator::test::userid_designators_optional ... ok
test cli::types::version::test::acceptable_if_newer_patch ... ok
test cli::types::version::test::acceptable_if_same ... ok
test cli::types::version::test::empty_string ... ok
test cli::types::version::test::four_ints ... ok
test cli::types::version::test::leading_dot ... ok
test cli::types::version::test::not_acceptable_if_newer_major ... ok
test cli::types::version::test::not_acceptable_if_older_major ... ok
test cli::types::version::test::not_acceptable_if_older_minor ... ok
test cli::types::version::test::not_acceptable_if_older_patch ... ok
test cli::types::version::test::not_int ... ok
test cli::types::version::test::not_int2 ... ok
test cli::types::version::test::one_int ... ok
test cli::types::version::test::trailing_dot ... ok
test cli::types::version::test::three_ints ... ok
test cli::sign::sq_sign ... FAILED
test cli::types::version::test::two_ints ... ok
test cli::types::userid_designator::test::userid_designators ... ok
test cli::pki::vouch::authorize::sq_pki_vouch_authorize ... FAILED
test cli::pki::vouch::list::sq_pki_vouch_list ... FAILED
test cli::pki::vouch::sq_pki_vouch ... FAILED
test cli::pki::vouch::replay::sq_pki_vouch_replay ... FAILED
test cli::verify::sq_verify ... FAILED
test test::verify_app ... ok

failures:

---- cli::cert::list::sq_cert_list stdout ----
Testing example from tool/src/cli/cert/list.rs:44
Executing: ["sq", "pki", "link", "add", "--cert", "EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--all"]

thread 'cli::cert::list::sq_cert_list' (8936) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::cert::lint::sq_cert_lint stdout ----
Testing example from tool/src/cli/cert/lint.rs:97
Executing: ["sq", "keyring", "merge", "--output=certs.pgp", "bob.pgp", "romeo.pgp"]

thread 'cli::cert::lint::sq_cert_lint' (8935) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::config::get::sq_config_get stdout ----
Testing example from tool/src/cli/config/get.rs:49
Executing: ["sq", "config", "get"]

thread 'cli::config::get::sq_config_get' (8937) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- cli::cert::export::sq_cert_export stdout ----
Testing example from tool/src/cli/cert/export.rs:48
Executing: ["sq", "pki", "link", "add", "--cert=EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--userid=Alice <alice@example.org>"]

thread 'cli::cert::export::sq_cert_export' (8933) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::cert::import::sq_cert_import stdout ----
Testing example from tool/src/cli/cert/import.rs:19
Executing: ["sq", "cert", "import", "juliet.pgp"]

thread 'cli::cert::import::sq_cert_import' (8934) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::config::inspect::policy::sq_config_inspect_policy stdout ----
Testing example from tool/src/cli/config/inspect/policy.rs:33
Executing: ["sq", "config", "inspect", "policy"]

thread 'cli::config::inspect::policy::sq_config_inspect_policy' (8940) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::config::inspect::paths::sq_config_inspect_paths stdout ----
Testing example from tool/src/cli/config/inspect/paths.rs:33
Executing: ["sq", "config", "inspect", "paths"]

thread 'cli::config::inspect::paths::sq_config_inspect_paths' (8939) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::config::inspect::network::sq_config_inspect_network stdout ----
Testing example from tool/src/cli/config/inspect/network.rs:32
Executing: ["sq", "config", "inspect", "network"]

thread 'cli::config::inspect::network::sq_config_inspect_network' (8938) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::config::template::sq_config_template stdout ----
Testing example from tool/src/cli/config/template.rs:43
Executing: ["sq", "config", "template"]

thread 'cli::config::template::sq_config_template' (8941) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::decrypt::sq_decrypt stdout ----
Testing example from tool/src/cli/decrypt.rs:47
Executing: ["sq", "decrypt", "--recipient-file", "juliet-secret.pgp", "ciphertext.pgp"]

thread 'cli::decrypt::sq_decrypt' (8942) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::inspect::sq_inspect stdout ----
Testing example from tool/src/cli/inspect.rs:41
Executing: ["sq", "inspect", "juliet.pgp"]

thread 'cli::inspect::sq_inspect' (8945) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::download::sq_download stdout ----
Testing example from tool/src/cli/download.rs:30
Executing: ["sq", "cert", "import", "debian/debian-cd-signing-key.pgp"]

thread 'cli::download::sq_download' (8943) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::encrypt::sq_encrypt stdout ----
Testing example from tool/src/cli/encrypt.rs:60
Executing: ["sq", "pki", "link", "add", "--cert", "EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--email", "alice@example.org"]

thread 'cli::encrypt::sq_encrypt' (8944) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::approvals::sq_key_approvals_list stdout ----
Testing example from tool/src/cli/key/approvals.rs:83
Executing: ["sq", "key", "approvals", "list", "--cert=EB28F26E2739A4870ECC47726F0073F60FD0CBF0"]

thread 'cli::key::approvals::sq_key_approvals_list' (8946) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::delete::sq_key_delete stdout ----
Testing example from tool/src/cli/key/delete.rs:63
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::delete::sq_key_delete' (8948) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::approvals::sq_key_approvals_update stdout ----
Testing example from tool/src/cli/key/approvals.rs:201
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::approvals::sq_key_approvals_update' (8947) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::list::sq_key_list stdout ----
Testing example from tool/src/cli/key/list.rs:64
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::list::sq_key_list' (8953) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::expire::sq_key_expire stdout ----
Testing example from tool/src/cli/key/expire.rs:35
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::expire::sq_key_expire' (8949) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::export::sq_key_export stdout ----
Testing example from tool/src/cli/key/export.rs:74
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::export::sq_key_export' (8950) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::import::sq_key_import stdout ----
Testing example from tool/src/cli/key/import.rs:31
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::import::sq_key_import' (8952) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::generate::sq_key_generate stdout ----
Testing example from tool/src/cli/key/generate.rs:340
Executing: ["sq", "key", "generate", "--own-key", "--without-password", "--name", "Alice", "--email", "alice@example.org"]

thread 'cli::key::generate::sq_key_generate' (8951) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::password::sq_key_password stdout ----
Testing example from tool/src/cli/key/password.rs:89
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::password::sq_key_password' (8954) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::rotate::sq_key_rotate stdout ----
Testing example from tool/src/cli/key/rotate.rs:281
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::rotate::sq_key_rotate' (8956) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::revoke::sq_key_revoke stdout ----
Testing example from tool/src/cli/key/revoke.rs:38
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::revoke::sq_key_revoke' (8955) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::subkey::password::sq_key_subkey_password stdout ----
Testing example from tool/src/cli/key/subkey/password.rs:134
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::subkey::password::sq_key_subkey_password' (8962) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::subkey::bind::sq_key_bind stdout ----
Testing example from tool/src/cli/key/subkey/bind.rs:188
Executing: ["sq", "key", "import", "alice-secret.pgp", "alice-new-secret.pgp"]

thread 'cli::key::subkey::bind::sq_key_bind' (8958) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::subkey::delete::sq_key_subkey_delete stdout ----
Testing example from tool/src/cli/key/subkey/delete.rs:103
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::subkey::delete::sq_key_subkey_delete' (8959) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::subkey::export::sq_subkey_key_export stdout ----
Testing example from tool/src/cli/key/subkey/export.rs:81
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::subkey::export::sq_subkey_key_export' (8961) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::subkey::revoke::sq_key_subkey_revoke stdout ----
Testing example from tool/src/cli/key/subkey/revoke.rs:186
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::subkey::revoke::sq_key_subkey_revoke' (8963) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::subkey::add::sq_key_subkey_add stdout ----
Testing example from tool/src/cli/key/subkey/add.rs:184
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::subkey::add::sq_key_subkey_add' (8957) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::subkey::expire::sq_key_subkey_expire stdout ----
Testing example from tool/src/cli/key/subkey/expire.rs:98
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::subkey::expire::sq_key_subkey_expire' (8960) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::userid::sq_key_userid_add stdout ----
Testing example from tool/src/cli/key/userid.rs:52
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::userid::sq_key_userid_add' (8964) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::keyring::sq_keyring_merge stdout ----
Testing example from tool/src/cli/keyring.rs:303
Executing: ["sq", "packet", "dearmor", "--output=bob-updates.pgp", "bob.pgp"]

thread 'cli::keyring::sq_keyring_merge' (8968) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::key::userid::sq_key_userid_revoke stdout ----
Testing example from tool/src/cli/key/userid.rs:176
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::key::userid::sq_key_userid_revoke' (8965) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::keyring::sq_keyring_filter stdout ----
Testing example from tool/src/cli/keyring.rs:260
Executing: ["sq", "keyring", "merge", "--output=certs.pgp", "bob.pgp", "romeo.pgp"]

thread 'cli::keyring::sq_keyring_filter' (8966) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::keyring::sq_keyring_list stdout ----
Testing example from tool/src/cli/keyring.rs:361
Executing: ["sq", "keyring", "merge", "--output=certs.pgp", "bob.pgp", "romeo.pgp"]

thread 'cli::keyring::sq_keyring_list' (8967) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::keyring::sq_keyring_split stdout ----
Testing example from tool/src/cli/keyring.rs:416
Executing: ["sq", "keyring", "merge", "--output=certs.pgp", "bob.pgp", "romeo.pgp"]

thread 'cli::keyring::sq_keyring_split' (8969) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::network::dane::sq_network_dane_generate stdout ----
Testing example from tool/src/cli/network/dane.rs:76
Executing: ["sq", "cert", "import", "juliet.pgp"]

thread 'cli::network::dane::sq_network_dane_generate' (8970) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::network::wkd::sq_network_wkd_publish stdout ----
Testing example from tool/src/cli/network/wkd.rs:154
Executing: ["sq", "cert", "import", "juliet.pgp"]

thread 'cli::network::wkd::sq_network_wkd_publish' (8975) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::packet::dearmor::sq_packet_dearmor stdout ----
Testing example from tool/src/cli/packet/dearmor.rs:53
Executing: ["sq", "packet", "dearmor", "--output=message.bin", "message.pgp"]

thread 'cli::packet::dearmor::sq_packet_dearmor' (8978) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::packet::armor::sq_packet_armor stdout ----
Testing example from tool/src/cli/packet/armor.rs:77
Executing: ["sq", "packet", "dearmor", "--output=message.bin", "message.pgp"]

thread 'cli::packet::armor::sq_packet_armor' (8977) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::packet::sq_packet_decrypt stdout ----
Testing example from tool/src/cli/packet.rs:233
Executing: ["sq", "packet", "decrypt", "--recipient-file", "bob-secret.pgp", "message.pgp"]

thread 'cli::packet::sq_packet_decrypt' (8979) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::packet::sq_packet_dump stdout ----
Testing example from tool/src/cli/packet.rs:151
Executing: ["sq", "packet", "dump", "juliet.pgp"]

thread 'cli::packet::sq_packet_dump' (8980) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::packet::sq_packet_join stdout ----
Testing example from tool/src/cli/packet.rs:389
Executing: ["sq", "packet", "split", "--output-prefix", "packet", "document.pgp"]

thread 'cli::packet::sq_packet_join' (8981) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::packet::sq_packet_split stdout ----
Testing example from tool/src/cli/packet.rs:325
Executing: ["sq", "packet", "split", "--output=-", "juliet.pgp"]

thread 'cli::packet::sq_packet_split' (8982) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::authenticate::sq_pki_authenticate stdout ----
Testing example from tool/src/cli/pki/authenticate.rs:142
Executing: ["sq", "pki", "link", "add", "--cert", "EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--all"]

thread 'cli::pki::authenticate::sq_pki_authenticate' (8983) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::identify::sq_pki_identify stdout ----
Testing example from tool/src/cli/pki/identify.rs:85
Executing: ["sq", "pki", "link", "add", "--cert", "EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--all"]

thread 'cli::pki::identify::sq_pki_identify' (8984) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::link::sq_pki_link_authorize stdout ----
Testing example from tool/src/cli/pki/link.rs:445
Executing: ["sq", "pki", "link", "authorize", "--unconstrained", "--cert=EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--all"]

thread 'cli::pki::link::sq_pki_link_authorize' (8987) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::link::sq_pki_link_add stdout ----
Testing example from tool/src/cli/pki/link.rs:260
Executing: ["sq", "pki", "link", "add", "--cert=EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--email=alice@example.org"]

thread 'cli::pki::link::sq_pki_link_add' (8986) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::link::sq_pki_link stdout ----
Testing example from tool/src/cli/pki/link.rs:116
Executing: ["sq", "pki", "link", "add", "--cert=EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--email=alice@example.org"]

thread 'cli::pki::link::sq_pki_link' (8985) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::link::sq_pki_link_list stdout ----
Testing example from tool/src/cli/pki/link.rs:596
Executing: ["sq", "pki", "link", "add", "--cert=EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--email=alice@example.org"]

thread 'cli::pki::link::sq_pki_link_list' (8988) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::link::sq_pki_link_retract stdout ----
Testing example from tool/src/cli/pki/link.rs:525
Executing: ["sq", "pki", "link", "add", "--cert=EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--add-email=alice@example.org"]

thread 'cli::pki::link::sq_pki_link_retract' (8989) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::path::sq_pki_path stdout ----
Testing example from tool/src/cli/pki/path.rs:130
Executing: ["sq", "pki", "path", "EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "511257EBBF077B7AEDAE5D093F68CB84CE537C9A", "--userid", "Bob <bob@example.org>"]

thread 'cli::pki::path::sq_pki_path' (8991) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::lookup::sq_pki_lookup stdout ----
Testing example from tool/src/cli/pki/lookup.rs:135
Executing: ["sq", "pki", "link", "add", "--cert", "EB28F26E2739A4870ECC47726F0073F60FD0CBF0", "--all"]

thread 'cli::pki::lookup::sq_pki_lookup' (8990) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::vouch::add::sq_pki_vouch_add stdout ----
Testing example from tool/src/cli/pki/vouch/add.rs:45
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::pki::vouch::add::sq_pki_vouch_add' (8992) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::sign::sq_sign stdout ----
Testing example from tool/src/cli/sign.rs:35
Executing: ["sq", "sign", "--signer-file", "juliet-secret.pgp", "--message", "document.txt"]

thread 'cli::sign::sq_sign' (8997) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::vouch::authorize::sq_pki_vouch_authorize stdout ----
Testing example from tool/src/cli/pki/vouch/authorize.rs:44
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::pki::vouch::authorize::sq_pki_vouch_authorize' (8993) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::vouch::list::sq_pki_vouch_list stdout ----
Testing example from tool/src/cli/pki/vouch/list.rs:43
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::pki::vouch::list::sq_pki_vouch_list' (8994) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::vouch::sq_pki_vouch stdout ----
Testing example from tool/src/cli/pki/vouch.rs:92
Executing: ["sq", "key", "import", "ca-secret.pgp"]

thread 'cli::pki::vouch::sq_pki_vouch' (8996) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::pki::vouch::replay::sq_pki_vouch_replay stdout ----
Testing example from tool/src/cli/pki/vouch/replay.rs:41
Executing: ["sq", "key", "import", "alice-secret.pgp"]

thread 'cli::pki::vouch::replay::sq_pki_vouch_replay' (8995) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`

---- cli::verify::sq_verify stdout ----
Testing example from tool/src/cli/verify.rs:49
Executing: ["sq", "cert", "import", "juliet.pgp"]

thread 'cli::verify::sq_verify' (9029) panicked at /build/sequoia-sq-1.5.1-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_sq` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_sq`


failures:
    cli::cert::export::sq_cert_export
    cli::cert::import::sq_cert_import
    cli::cert::lint::sq_cert_lint
    cli::cert::list::sq_cert_list
    cli::config::get::sq_config_get
    cli::config::inspect::network::sq_config_inspect_network
    cli::config::inspect::paths::sq_config_inspect_paths
    cli::config::inspect::policy::sq_config_inspect_policy
    cli::config::template::sq_config_template
    cli::decrypt::sq_decrypt
    cli::download::sq_download
    cli::encrypt::sq_encrypt
    cli::inspect::sq_inspect
    cli::key::approvals::sq_key_approvals_list
    cli::key::approvals::sq_key_approvals_update
    cli::key::delete::sq_key_delete
    cli::key::expire::sq_key_expire
    cli::key::export::sq_key_export
    cli::key::generate::sq_key_generate
    cli::key::import::sq_key_import
    cli::key::list::sq_key_list
    cli::key::password::sq_key_password
    cli::key::revoke::sq_key_revoke
    cli::key::rotate::sq_key_rotate
    cli::key::subkey::add::sq_key_subkey_add
    cli::key::subkey::bind::sq_key_bind
    cli::key::subkey::delete::sq_key_subkey_delete
    cli::key::subkey::expire::sq_key_subkey_expire
    cli::key::subkey::export::sq_subkey_key_export
    cli::key::subkey::password::sq_key_subkey_password
    cli::key::subkey::revoke::sq_key_subkey_revoke
    cli::key::userid::sq_key_userid_add
    cli::key::userid::sq_key_userid_revoke
    cli::keyring::sq_keyring_filter
    cli::keyring::sq_keyring_list
    cli::keyring::sq_keyring_merge
    cli::keyring::sq_keyring_split
    cli::network::dane::sq_network_dane_generate
    cli::network::wkd::sq_network_wkd_publish
    cli::packet::armor::sq_packet_armor
    cli::packet::dearmor::sq_packet_dearmor
    cli::packet::sq_packet_decrypt
    cli::packet::sq_packet_dump
    cli::packet::sq_packet_join
    cli::packet::sq_packet_split
    cli::pki::authenticate::sq_pki_authenticate
    cli::pki::identify::sq_pki_identify
    cli::pki::link::sq_pki_link
    cli::pki::link::sq_pki_link_add
    cli::pki::link::sq_pki_link_authorize
    cli::pki::link::sq_pki_link_list
    cli::pki::link::sq_pki_link_retract
    cli::pki::lookup::sq_pki_lookup
    cli::pki::path::sq_pki_path
    cli::pki::vouch::add::sq_pki_vouch_add
    cli::pki::vouch::authorize::sq_pki_vouch_authorize
    cli::pki::vouch::list::sq_pki_vouch_list
    cli::pki::vouch::replay::sq_pki_vouch_replay
    cli::pki::vouch::sq_pki_vouch
    cli::sign::sq_sign
    cli::verify::sq_verify

test result: FAILED. 37 passed; 61 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.08s

[1m[91merror[0m: test failed, to rerun pass `-p sequoia-sq --bin sq`
```
### Additional context

I think this is the same build job, might be older

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@doronbehar @dvn0 @ap-1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608749

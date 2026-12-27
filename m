From: "tb148" <tb148@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wasmtime
Date: Sun, 27 Dec 2026 10:28:52 +0000
Message-ID: <607985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607985
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Run `nix build nixpkgs#wasmtime`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358383011

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/qrw91k5jlpzmxjc6phkjk8awgy6n06fy-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/wasmtime-51.0.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target x86_64-unknown-linux-gnu --offline --profile release --package wasmtime-cli --package wasmtime-c-api
[1m[92m   Compiling[0m proc-macro2 v1.0.101
[1m[92m   Compiling[0m quote v1.0.41
[1m[92m   Compiling[0m unicode-ident v1.0.24
[1m[92m   Compiling[0m serde_core v1.0.228
[1m[92m   Compiling[0m libc v0.2.190
[1m[92m   Compiling[0m syn v2.0.106
[1m[92m   Compiling[0m jobserver v0.1.32
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m serde v1.0.228
[1m[92m   Compiling[0m find-msvc-tools v0.1.4
[1m[92m   Compiling[0m cc v1.2.41
[1m[92m   Compiling[0m serde_derive v1.0.228
[1m[92m   Compiling[0m anyhow v1.0.103
[1m[92m   Compiling[0m foldhash v0.2.0
[1m[92m   Compiling[0m hashbrown v0.17.0
[1m[92m   Compiling[0m cfg-if v1.0.0
[1m[92m   Compiling[0m libm v0.2.16
[1m[92m   Compiling[0m equivalent v1.0.1
[1m[92m   Compiling[0m log v0.4.28
[1m[92m   Compiling[0m bitflags v2.11.1
[1m[92m   Compiling[0m indexmap v2.14.0
[1m[92m   Compiling[0m syn v3.0.5
[1m[92m   Compiling[0m memchr v2.7.6
[1m[92m   Compiling[0m thiserror-impl v2.0.17
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m wasmtime-internal-core v51.0.1 (/build/source/crates/core)
[1m[92m   Compiling[0m smallvec v1.15.1
[1m[92m   Compiling[0m stable_deref_trait v1.2.0
[1m[92m   Compiling[0m heck v0.5.0
[1m[92m   Compiling[0m cranelift-bitset v0.138.1 (/build/source/cranelift/bitset)
[1m[92m   Compiling[0m semver v1.0.27
[1m[92m   Compiling[0m wasmparser v0.263.0
[1m[92m   Compiling[0m version_check v0.9.4
[1m[92m   Compiling[0m thiserror v2.0.17
[1m[92m   Compiling[0m typenum v1.15.0
[1m[92m   Compiling[0m generic-array v0.14.5
[1m[92m   Compiling[0m cranelift-srcgen v0.138.1 (/build/source/cranelift/srcgen)
[1m[92m   Compiling[0m cranelift-assembler-x64-meta v0.138.1 (/build/source/cranelift/assembler-x64/meta)
[1m[92m   Compiling[0m aho-corasick v1.0.2
[1m[92m   Compiling[0m allocator-api2 v0.2.20
[1m[92m   Compiling[0m bumpalo v3.20.2
[1m[92m   Compiling[0m pulley-macros v51.0.1 (/build/source/pulley/macros)
[1m[92m   Compiling[0m once_cell v1.19.0
[1m[92m   Compiling[0m leb128fmt v0.1.0
[1m[92m   Compiling[0m rustix v1.1.5
[1m[92m   Compiling[0m target-lexicon v0.13.5
[1m[92m   Compiling[0m hashbrown v0.16.1
[1m[92m   Compiling[0m gimli v0.33.0
[1m[92m   Compiling[0m wasm-encoder v0.263.0
[1m[92m   Compiling[0m cranelift-entity v0.138.1 (/build/source/cranelift/entity)
[1m[92m   Compiling[0m cobs v0.3.0
[1m[92m   Compiling[0m wasmtime-internal-versioned-export-macros v51.0.1 (/build/source/crates/versioned-export-macros)
[1m[92m   Compiling[0m pin-project-lite v0.2.14
[1m[92m   Compiling[0m linux-raw-sys v0.12.1
[1m[92m   Compiling[0m serde_json v1.0.140
[1m[92m   Compiling[0m crc32fast v1.3.2
[1m[92m   Compiling[0m cranelift-isle v0.138.1 (/build/source/cranelift/isle/isle)
[1m[92m   Compiling[0m postcard v1.1.3
[1m[92m   Compiling[0m cranelift-bforest v0.138.1 (/build/source/cranelift/bforest)
[1m[92m   Compiling[0m pulley-interpreter v51.0.1 (/build/source/pulley)
[1m[92m   Compiling[0m block-buffer v0.10.2
[1m[92m   Compiling[0m crypto-common v0.1.6
[1m[92m   Compiling[0m capstone-sys v0.18.0
[1m[92m   Compiling[0m itoa v1.0.14
[1m[92m   Compiling[0m termcolor v1.4.1
[1m[92m   Compiling[0m cranelift-codegen-shared v0.138.1 (/build/source/cranelift/codegen/shared)
[1m[92m   Compiling[0m cranelift-codegen-meta v0.138.1 (/build/source/cranelift/codegen/meta)
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m cranelift-assembler-x64 v0.138.1 (/build/source/cranelift/assembler-x64)
[1m[92m   Compiling[0m cpp_demangle v0.5.1
[1m[92m   Compiling[0m cpufeatures v0.2.7
[1m[92m   Compiling[0m bytes v1.11.1
[1m[92m   Compiling[0m rustc-hash v2.1.1
[1m[92m   Compiling[0m sha2 v0.10.2
[1m[92m   Compiling[0m cranelift-codegen v0.138.1 (/build/source/cranelift/codegen)
[1m[92m   Compiling[0m object v0.40.0
[1m[92m   Compiling[0m arbitrary v1.4.2
[1m[92m   Compiling[0m static_assertions v1.1.0
[1m[92m   Compiling[0m futures-core v0.3.31
[1m[92m   Compiling[0m cranelift-control v0.138.1 (/build/source/cranelift/control)
[1m[92m   Compiling[0m capstone v0.14.0
[1m[92m   Compiling[0m regalloc2 v0.15.2
[1m[92m   Compiling[0m wasmprinter v0.263.0
[1m[92m   Compiling[0m futures-sink v0.3.31
[1m[92m   Compiling[0m wasmtime-internal-component-util v51.0.1 (/build/source/crates/component-util)
[1m[92m   Compiling[0m pkg-config v0.3.32
[1m[92m   Compiling[0m rustc-demangle v0.1.24
[1m[92m   Compiling[0m wasmtime-environ v51.0.1 (/build/source/crates/environ)
[1m[92m   Compiling[0m zstd-sys v2.1.2+zstd.1.5.7
[1m[92m   Compiling[0m crossbeam-utils v0.8.20
[1m[92m   Compiling[0m synstructure v0.13.1
[1m[92m   Compiling[0m either v1.13.0
[1m[92m   Compiling[0m slab v0.4.11
[1m[92m   Compiling[0m ryu v1.0.9
[1m[92m   Compiling[0m crossbeam-epoch v0.9.20
[1m[92m   Compiling[0m wasmtime-internal-unwinder v51.0.1 (/build/source/crates/unwinder)
[1m[92m   Compiling[0m regex-syntax v0.8.5
[1m[92m   Compiling[0m regex-automata v0.4.11
[1m[92m   Compiling[0m futures-channel v0.3.31
[1m[92m   Compiling[0m gimli v0.34.0
[1m[92m   Compiling[0m rayon-core v1.12.0
[1m[92m   Compiling[0m wasmtime-internal-cranelift v51.0.1 (/build/source/crates/cranelift)
[1m[92m   Compiling[0m unicode-width v0.2.0
[1m[92m   Compiling[0m zstd-safe v8.2.0
[1m[92m   Compiling[0m id-arena v2.3.0
[1m[92m   Compiling[0m wit-parser v0.263.0
[1m[92m   Compiling[0m wast v263.0.0
[1m[92m   Compiling[0m logos-codegen v0.16.1
[1m[92m   Compiling[0m wasm-metadata v0.263.0
[1m[92m   Compiling[0m itertools v0.14.0
[1m[92m   Compiling[0m zerofrom-derive v0.1.5
[1m[92m   Compiling[0m cranelift-frontend v0.138.1 (/build/source/cranelift/frontend)
[1m[92m   Compiling[0m cranelift-native v0.138.1 (/build/source/cranelift/native)
[1m[92m   Compiling[0m ittapi-sys v0.4.0
[1m[92m   Compiling[0m winnow v1.0.4
[1m[92m   Compiling[0m autocfg v1.1.0
[1m[92m   Compiling[0m winch-codegen v51.0.1 (/build/source/winch/codegen)
[1m[92m   Compiling[0m option-ext v0.2.0
[1m[92m   Compiling[0m dirs-sys v0.5.0
[1m[92m   Compiling[0m rayon v1.5.3
[1m[92m   Compiling[0m toml_parser v1.1.3+spec-1.1.0
[1m[92m   Compiling[0m zerofrom v0.1.5
[1m[92m   Compiling[0m wit-component v0.263.0
[1m[92m   Compiling[0m crossbeam-deque v0.8.1
[1m[92m   Compiling[0m logos-derive v0.16.1
[1m[92m   Compiling[0m yoke-derive v0.7.5
[1m[92m   Compiling[0m wasmtime-internal-fiber v51.0.1 (/build/source/crates/fiber)
[1m[92m   Compiling[0m wasmtime-internal-jit-debug v51.0.1 (/build/source/crates/jit-debug)
[1m[92m   Compiling[0m toml_datetime v1.1.1+spec-1.1.0
[1m[92m   Compiling[0m serde_spanned v1.1.1
[1m[92m   Compiling[0m wasmtime-internal-cache v51.0.1 (/build/source/crates/cache)
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m toml_writer v1.1.2+spec-1.1.0
[1m[92m   Compiling[0m futures-io v0.3.31
[1m[92m   Compiling[0m uuid v1.0.0
[1m[92m   Compiling[0m fixedbitset v0.4.2
[1m[92m   Compiling[0m encoding_rs v0.8.31
[1m[92m   Compiling[0m futures-task v0.3.31
[1m[92m   Compiling[0m futures-util v0.3.31
[1m[92m   Compiling[0m petgraph v0.6.5
[1m[92m   Compiling[0m debugid v0.8.0
[1m[92m   Compiling[0m toml v1.1.4+spec-1.1.0
[1m[92m   Compiling[0m yoke v0.7.5
[1m[92m   Compiling[0m logos v0.16.1
[1m[92m   Compiling[0m wasmtime-internal-wit-bindgen v51.0.1 (/build/source/crates/wit-bindgen)
[1m[92m   Compiling[0m zstd v0.14.3
[1m[92m   Compiling[0m directories v6.0.0
[1m[92m   Compiling[0m wat v1.263.0
[1m[92m   Compiling[0m wasmtime v51.0.1 (/build/source/crates/wasmtime)
[1m[92m   Compiling[0m zerovec-derive v0.10.3
[1m[92m   Compiling[0m base64 v0.22.1
[1m[92m   Compiling[0m wasmtime-internal-component-macro v51.0.1 (/build/source/crates/component-macro)
[1m[92m   Compiling[0m wasmtime-internal-winch v51.0.1 (/build/source/crates/winch)
[1m[92m   Compiling[0m zerovec v0.10.4
[1m[92m   Compiling[0m wasm-compose v0.263.0
[1m[92m   Compiling[0m ittapi v0.4.0
[1m[92m   Compiling[0m wasm-wave v0.263.0
[1m[92m   Compiling[0m fxprof-processed-profile v0.8.1
[1m[92m   Compiling[0m futures v0.3.31
[1m[92m   Compiling[0m memfd v0.6.5
[1m[92m   Compiling[0m addr2line v0.26.0
[1m[92m   Compiling[0m tracing-core v0.1.34
[1m[92m   Compiling[0m wasmtime-internal-jit-icache-coherence v51.0.1 (/build/source/crates/jit-icache-coherence)
[1m[92m   Compiling[0m async-trait v0.1.89
[1m[92m   Compiling[0m displaydoc v0.2.5
[1m[92m   Compiling[0m tracing-attributes v0.1.30
[1m[92m   Compiling[0m tracing v0.1.41
[1m[92m   Compiling[0m tinystr v0.7.6
[1m[92m   Compiling[0m writeable v0.5.5
[1m[92m   Compiling[0m litemap v0.7.4
[1m[92m   Compiling[0m icu_locid v1.5.0
[1m[92m   Compiling[0m mio v1.2.4
[1m[92m   Compiling[0m socket2 v0.6.3
[1m[92m   Compiling[0m signal-hook-registry v1.4.1
[1m[92m   Compiling[0m tokio-macros v2.7.0
[1m[92m   Compiling[0m icu_provider_macros v1.5.0
[1m[92m   Compiling[0m thiserror v1.0.65
[1m[92m   Compiling[0m icu_provider v1.5.0
[1m[92m   Compiling[0m tokio v1.54.1
[1m[92m   Compiling[0m thiserror-impl v1.0.65
[1m[92m   Compiling[0m icu_locid_transform_data v1.5.0
[1m[92m   Compiling[0m leb128 v0.2.5
[1m[92m   Compiling[0m wast v35.0.2
[1m[92m   Compiling[0m icu_locid_transform v1.5.0
[1m[92m   Compiling[0m icu_collections v1.5.0
[1m[92m   Compiling[0m icu_properties_data v1.5.0
[1m[92m   Compiling[0m icu_properties v1.5.1
[1m[92m   Compiling[0m witx v0.9.1
[1m[92m   Compiling[0m ring v0.17.14
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m write16 v1.0.0
[1m[92m   Compiling[0m icu_normalizer_data v1.5.0
[1m[92m   Compiling[0m getrandom v0.4.2
[1m[92m   Compiling[0m wiggle-macro v51.0.1 (/build/source/crates/wiggle/macro)
[1m[92m   Compiling[0m utf16_iter v1.0.5
[1m[92m   Compiling[0m rand_core v0.10.0
[1m[92m   Compiling[0m icu_normalizer v1.5.0
[1m[92m   Compiling[0m wiggle-generate v51.0.1 (/build/source/crates/wiggle/generate)
[1m[92m   Compiling[0m regex-syntax v0.7.4
[1m[92m   Compiling[0m zeroize v1.8.2
[1m[92m   Compiling[0m rustls-pki-types v1.13.1
[1m[92m   Compiling[0m regex-automata v0.3.3
[1m[92m   Compiling[0m idna_adapter v1.2.0
[1m[92m   Compiling[0m http v1.5.0
[1m[92m   Compiling[0m getrandom v0.2.15
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m percent-encoding v2.3.2
[1m[92m   Compiling[0m untrusted v0.9.0
[1m[92m   Compiling[0m cpufeatures v0.3.0
[1m[92m   Compiling[0m chacha20 v0.10.0
[1m[92m   Compiling[0m form_urlencoded v1.2.2
[1m[92m   Compiling[0m anstyle-parse v0.2.7
[1m[92m   Compiling[0m idna v1.1.0
[1m[92m   Compiling[0m wiggle v51.0.1 (/build/source/crates/wiggle)
[1m[92m   Compiling[0m regex v1.9.1
[1m[92m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[92m   Compiling[0m rustls v0.23.46
[1m[92m   Compiling[0m anstyle-query v1.1.5
[1m[92m   Compiling[0m colorchoice v1.0.4
[1m[92m   Compiling[0m anstyle v1.0.13
[1m[92m   Compiling[0m httparse v1.10.1
[1m[92m   Compiling[0m anstream v0.6.21
[1m[92m   Compiling[0m env_filter v0.1.2
[1m[92m   Compiling[0m url v2.5.7
[1m[92m   Compiling[0m rustls-webpki v0.103.16
[1m[92m   Compiling[0m rand v0.10.1
[1m[92m   Compiling[0m http-body v1.0.1
[1m[92m   Compiling[0m wasmtime-wasi-io v51.0.1 (/build/source/crates/wasi-io)
[1m[92m   Compiling[0m tokio-util v0.7.16
[1m[92m   Compiling[0m rustix-linux-procfs v0.1.1
[1m[92m   Compiling[0m try-lock v0.2.4
[1m[92m   Compiling[0m atomic-waker v1.1.2
[1m[92m   Compiling[0m subtle v2.5.0
[1m[92m   Compiling[0m humantime v2.1.0
[1m[92m   Compiling[0m openvino-finder v0.11.0
[1m[92m   Compiling[0m env_logger v0.11.5
[1m[92m   Compiling[0m h2 v0.4.20
[1m[92m   Compiling[0m want v0.3.2
[1m[92m   Compiling[0m wasmtime-wasi v51.0.1 (/build/source/crates/wasi)
[1m[92m   Compiling[0m terminal_size v0.4.4
[1m[92m   Compiling[0m httpdate v1.0.2
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m clap_lex v0.7.5
[1m[92m   Compiling[0m clap_builder v4.5.48
[1m[92m   Compiling[0m hyper v1.12.0
[1m[92m   Compiling[0m tokio-rustls v0.26.4
[1m[92m   Compiling[0m openvino-sys v0.11.0
[1m[92m   Compiling[0m webpki-roots v1.0.11
[1m[92m   Compiling[0m clap_derive v4.5.47
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m clap v4.5.48
[1m[92m   Compiling[0m http-body-util v0.1.3
[1m[92m   Compiling[0m is-terminal v0.4.17
[1m[92m   Compiling[0m libloading v0.8.6
[1m[92m   Compiling[0m lazy_static v1.4.0
[1m[92m   Compiling[0m env_logger v0.10.0
[1m[92m   Compiling[0m sharded-slab v0.1.4
[1m[92m   Compiling[0m wasmtime-wasi-http v51.0.1 (/build/source/crates/wasi-http)
[1m[92m   Compiling[0m matchers v0.2.0
[1m[92m   Compiling[0m wasmtime-wasi-nn v51.0.1 (/build/source/crates/wasi-nn)
[1m[92m   Compiling[0m tracing-log v0.2.0
[1m[92m   Compiling[0m thread_local v1.1.4
[1m[92m   Compiling[0m nu-ansi-term v0.50.3
[1m[92m   Compiling[0m tracing-subscriber v0.3.20
[1m[92m   Compiling[0m openvino v0.11.0
[1m[92m   Compiling[0m file-per-thread-logger v0.2.0
[1m[92m   Compiling[0m json-from-wast v0.263.0
[1m[92m   Compiling[0m wasmtime-c-api-impl v51.0.1 (/build/source/crates/c-api)
[1m[92m   Compiling[0m fastrand v2.3.0
[1m[92m   Compiling[0m wasmtime-cli v51.0.1 (/build/source)
[1m[92m   Compiling[0m tempfile v3.27.0
[1m[92m   Compiling[0m wasmtime-wast v51.0.1 (/build/source/crates/wast)
[1m[92m   Compiling[0m wasmtime-cli-flags v51.0.1 (/build/source/crates/cli-flags)
[1m[92m   Compiling[0m wasmtime-wizer v51.0.1 (/build/source/crates/wizer)
[1m[92m   Compiling[0m clap_complete v4.5.58
[1m[92m   Compiling[0m wasmtime-wasi-tls v51.0.1 (/build/source/crates/wasi-tls)
[1m[92m   Compiling[0m hyper-util v0.1.21
[1m[92m   Compiling[0m wasmtime-internal-debugger v51.0.1 (/build/source/crates/debugger)
[1m[92m   Compiling[0m wasmtime-internal-explorer v51.0.1 (/build/source/crates/explorer)
[1m[92m   Compiling[0m wasmtime-wasi-config v51.0.1 (/build/source/crates/wasi-config)
[1m[92m   Compiling[0m wasmtime-wasi-keyvalue v51.0.1 (/build/source/crates/wasi-keyvalue)
[1m[92m   Compiling[0m wasmtime-internal-c-api-macros v51.0.1 (/build/source/crates/c-api-macros)
[1m[92m   Compiling[0m wasmtime-c-api v51.0.1 (/build/source/crates/c-api/artifact)
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 16m 06s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 16 minutes 7 seconds
Running phase: installPhase
Executing cargoInstallHook
Moving /nix/store/d6ma2ldjvsysigqllx5jg27pjplmf8s4-wasmtime-51.0.1/lib to /nix/store/4d4q2x5vhlccynjf6b71b6nh3gvzv8cb-wasmtime-51.0.1-lib/lib
cp: missing destination file operand after '/nix/store/mrs97sbm9d31v7hacg6vpls880bkk5xh-wasmtime-51.0.1-dev/include'
Try 'cp --help' for more information.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.97.0-dev-0553241
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, x86_64-windows
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tb148/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tb148/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tb148/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tb148/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2bacwdm3841s1caj58axjl30gpnjsdzr-lix-2.97.0-dev-0553241/share`
 - nixpkgs: `/nix/store/yjyzlba60d73wrg63794s7d9x4pxhm1k-source`

### Notify maintainers


@ereslibre @nekowinston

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607985

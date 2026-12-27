From: "CrumblyLiquid" <CrumblyLiquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rsbkb
Date: Sun, 27 Dec 2026 12:56:52 +0000
Message-ID: <608035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608035
X-GitHub-Login: CrumblyLiquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Add to `environment.systemPackages` and try to rebuild the system.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9pqs3f0mgs829rv0nszsdgsv542hf068-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/rsbkb-1.9-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling proc-macro2 v1.0.101
   Compiling unicode-ident v1.0.18
   Compiling autocfg v1.5.0
   Compiling utf8parse v0.2.2
   Compiling libc v0.2.175
   Compiling thiserror v1.0.69
   Compiling is_terminal_polyfill v1.70.1
   Compiling anyhow v1.0.99
   Compiling anstyle-query v1.1.4
   Compiling memchr v2.7.5
   Compiling anstyle v1.0.11
   Compiling colorchoice v1.0.4
   Compiling anstyle-parse v0.2.7
   Compiling clap_lex v0.7.5
   Compiling regex-syntax v0.8.5
   Compiling powerfmt v0.2.0
   Compiling heck v0.5.0
   Compiling anstream v0.6.20
   Compiling strsim v0.11.1
   Compiling deranged v0.4.0
   Compiling num-conv v0.1.0
   Compiling adler2 v2.0.1
   Compiling num-traits v0.2.19
   Compiling plain v0.2.3
   Compiling crc-catalog v2.4.0
   Compiling num_threads v0.1.7
   Compiling itoa v1.0.15
   Compiling log v0.4.27
   Compiling aho-corasick v1.1.3
   Compiling clap_builder v4.5.44
   Compiling time-core v0.1.4
   Compiling lazy_static v1.5.0
   Compiling crc v3.3.0
   Compiling miniz_oxide v0.8.9
   Compiling percent-encoding v2.3.2
   Compiling glob v0.3.3
   Compiling quote v1.0.40
   Compiling hex v0.4.3
   Compiling time v0.3.41
   Compiling memmap2 v0.9.7
   Compiling syn v2.0.106
   Compiling base64 v0.22.1
   Compiling num-integer v0.1.46
   Compiling num-bigint v0.4.6
   Compiling regex-automata v0.4.9
   Compiling thiserror-impl v1.0.69
   Compiling scroll_derive v0.13.0
   Compiling clap_derive v4.5.45
   Compiling scroll v0.13.0
   Compiling goblin v0.10.1
   Compiling htmlentity v1.3.2
   Compiling regex v1.11.1
   Compiling clap v4.5.45
   Compiling rsbkb v1.9.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 38.64s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 39 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 12 --profile release --target x86_64-unknown-linux-gnu --offline --
   Compiling getrandom v0.3.3
   Compiling cfg-if v1.0.3
   Compiling zerocopy v0.8.26
   Compiling doc-comment v0.3.3
   Compiling predicates-core v1.0.9
   Compiling rustix v1.0.8
   Compiling bitflags v2.9.2
   Compiling float-cmp v0.10.0
   Compiling difflib v0.4.0
   Compiling termtree v0.5.1
   Compiling normalize-line-endings v0.3.0
   Compiling assert_cmd v2.0.17
   Compiling linux-raw-sys v0.9.4
   Compiling wait-timeout v0.2.1
   Compiling predicates-tree v1.0.12
   Compiling bstr v1.12.0
   Compiling fastrand v2.3.0
   Compiling once_cell v1.21.3
   Compiling predicates v3.1.3
   Compiling rand_core v0.9.3
   Compiling ppv-lite86 v0.2.21
   Compiling rand_chacha v0.9.0
   Compiling tempfile v3.21.0
   Compiling rand v0.9.2
   Compiling rsbkb v1.9.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 20.18s
     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb-9cd5b9a6b233b10d)

running 62 tests
test b64app::tests::test_b64_enc ... ok
test b64app::tests::test_b64_inv_lenient ... ok
test b64app::tests::test_b64_url_enc ... ok
test b64app::tests::test_encode_and_back ... ok
test b64app::tests::test_encode_and_back_url ... ok
test baseapp::tests::test_base_cli_arg ... FAILED
test baseapp::tests::test_base_cli_arg_to ... FAILED
test baseapp::tests::test_base_cli_arg_from_to ... FAILED
test baseapp::tests::test_base_cli_no_radix ... FAILED
test baseapp::tests::test_base_cli_stdin ... FAILED
test crcapp::tests::test_crc ... ok
test crcapp::tests::test_crc16 ... ok
test crcapp::tests::test_crc32 ... ok
test bgrepapp::tests::test_cli ... FAILED
test entropyapp::tests::test ... ok
test bgrepapp::tests::test_cli_multiple ... FAILED
test escapeapp::tests::test_base_escape_arg_auto ... FAILED
test escapeapp::tests::test_base_escape_stdin_auto ... FAILED
test bgrepapp::tests::test_recursive ... FAILED
test escapeapp::tests::test_base_escape_stdin_auto_multiline ... FAILED
test escapeapp::tests::test_base_escape_stdin_bash ... FAILED
test escapeapp::tests::test_base_escape_stdin_bash_single ... FAILED
test escapeapp::tests::test_base_escape_stdin_no_detect ... FAILED
test escapeapp::tests::test_base_escape_stdin_posix_shell ... FAILED
test escapeapp::tests::test_base_escape_stdin_single ... FAILED
test escapeapp::tests::test_base_escape_stdin_single_noquote ... FAILED
test flateapp::tests::test_inflate ... ok
test flateapp::tests::test_inflate_no_header ... ok
test flateapp::tests::test_inflate_trunc ... ok
test hexapp::tests::test_hex ... ok
test hexapp::tests::test_hex_cli_arg ... FAILED
test hexapp::tests::test_unhex ... ok
test hexapp::tests::test_hex_cli_stdin ... FAILED
test hexapp::tests::test_unhex_cli_arg ... FAILED
test hexapp::tests::test_unhex_cli_stdin_hexonly ... FAILED
test hexapp::tests::test_unhex_cli_stdin ... FAILED
test hexapp::tests::test_unhex_cli_stdin_strict ... FAILED
test hexapp::tests::test_unhex_hexonly ... ok
test patternapp::tests::test_gen ... ok
test patternapp::tests::test_not_found ... ok
test patternapp::tests::test_off ... ok
test sliceapp::tests::test_cli_stdin ... FAILED
test sliceapp::tests::test_cli_file ... FAILED
test sliceapp::tests::test_empty_slice ... ok
test timeapp::tests::test_tsdec_decimal ... ok
test sliceapp::tests::test_slice ... ok
test timeapp::tests::test_tsdec_hex ... ok
test sliceapp::tests::test_slice_end_from_end ... ok
test sliceapp::tests::test_slice_to_end ... ok
test timeapp::tests::test_tsdec_verbose_cli_stdin ... FAILED
test timeapp::tests::test_tsenc ... ok
test timeapp::tests::test_tsenc_cli_stdin ... FAILED
test urlapp::tests::test_urlenc ... ok
test urlapp::tests::test_urlenc_00_ff ... ok
test urlapp::tests::test_urlenc_cli_arg ... FAILED
test urlapp::tests::test_urlenc_cli_arg_custom ... FAILED
test urlapp::tests::test_urlenc_cli_arg_exclude ... FAILED
test urlapp::tests::test_urlencdec ... ok
test urlapp::tests::test_urlenc_stdin ... FAILED
test xorapp::tests::test_simple ... ok
test xorapp::tests::test_hex_key_cli ... FAILED
test xorapp::tests::test_key_file_cli_stdin ... FAILED

failures:

---- baseapp::tests::test_base_cli_arg stdout ----

thread 'baseapp::tests::test_base_cli_arg' (1009) panicked at src/baseapp.rs:110:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- baseapp::tests::test_base_cli_arg_to stdout ----

thread 'baseapp::tests::test_base_cli_arg_to' (1011) panicked at src/baseapp.rs:141:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- baseapp::tests::test_base_cli_arg_from_to stdout ----

thread 'baseapp::tests::test_base_cli_arg_from_to' (1010) panicked at src/baseapp.rs:120:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- baseapp::tests::test_base_cli_no_radix stdout ----

thread 'baseapp::tests::test_base_cli_no_radix' (1012) panicked at src/baseapp.rs:100:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- baseapp::tests::test_base_cli_stdin stdout ----

thread 'baseapp::tests::test_base_cli_stdin' (1013) panicked at src/baseapp.rs:130:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- bgrepapp::tests::test_cli stdout ----

thread 'bgrepapp::tests::test_cli' (1014) panicked at src/bgrepapp.rs:205:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- bgrepapp::tests::test_cli_multiple stdout ----

thread 'bgrepapp::tests::test_cli_multiple' (1015) panicked at src/bgrepapp.rs:221:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- escapeapp::tests::test_base_escape_arg_auto stdout ----

thread 'escapeapp::tests::test_base_escape_arg_auto' (1021) panicked at src/escapeapp.rs:283:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- escapeapp::tests::test_base_escape_stdin_auto stdout ----

thread 'escapeapp::tests::test_base_escape_stdin_auto' (1022) panicked at src/escapeapp.rs:293:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- bgrepapp::tests::test_recursive stdout ----

thread 'bgrepapp::tests::test_recursive' (1016) panicked at src/bgrepapp.rs:244:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- escapeapp::tests::test_base_escape_stdin_auto_multiline stdout ----

thread 'escapeapp::tests::test_base_escape_stdin_auto_multiline' (1023) panicked at src/escapeapp.rs:317:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- escapeapp::tests::test_base_escape_stdin_bash stdout ----

thread 'escapeapp::tests::test_base_escape_stdin_bash' (1024) panicked at src/escapeapp.rs:340:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- escapeapp::tests::test_base_escape_stdin_bash_single stdout ----

thread 'escapeapp::tests::test_base_escape_stdin_bash_single' (1025) panicked at src/escapeapp.rs:329:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- escapeapp::tests::test_base_escape_stdin_no_detect stdout ----

thread 'escapeapp::tests::test_base_escape_stdin_no_detect' (1026) panicked at src/escapeapp.rs:304:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- escapeapp::tests::test_base_escape_stdin_posix_shell stdout ----

thread 'escapeapp::tests::test_base_escape_stdin_posix_shell' (1027) panicked at src/escapeapp.rs:351:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- escapeapp::tests::test_base_escape_stdin_single stdout ----

thread 'escapeapp::tests::test_base_escape_stdin_single' (1028) panicked at src/escapeapp.rs:362:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- escapeapp::tests::test_base_escape_stdin_single_noquote stdout ----

thread 'escapeapp::tests::test_base_escape_stdin_single_noquote' (1029) panicked at src/escapeapp.rs:373:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- hexapp::tests::test_hex_cli_arg stdout ----

thread 'hexapp::tests::test_hex_cli_arg' (1034) panicked at src/hexapp.rs:143:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- hexapp::tests::test_hex_cli_stdin stdout ----

thread 'hexapp::tests::test_hex_cli_stdin' (1035) panicked at src/hexapp.rs:153:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- hexapp::tests::test_unhex_cli_arg stdout ----

thread 'hexapp::tests::test_unhex_cli_arg' (1037) panicked at src/hexapp.rs:164:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- hexapp::tests::test_unhex_cli_stdin_hexonly stdout ----

thread 'hexapp::tests::test_unhex_cli_stdin_hexonly' (1039) panicked at src/hexapp.rs:185:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- hexapp::tests::test_unhex_cli_stdin stdout ----

thread 'hexapp::tests::test_unhex_cli_stdin' (1038) panicked at src/hexapp.rs:174:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- hexapp::tests::test_unhex_cli_stdin_strict stdout ----

thread 'hexapp::tests::test_unhex_cli_stdin_strict' (1040) panicked at src/hexapp.rs:196:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- sliceapp::tests::test_cli_stdin stdout ----

thread 'sliceapp::tests::test_cli_stdin' (1046) panicked at src/sliceapp.rs:378:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- sliceapp::tests::test_cli_file stdout ----

thread 'sliceapp::tests::test_cli_file' (1045) panicked at src/sliceapp.rs:322:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- timeapp::tests::test_tsdec_verbose_cli_stdin stdout ----

thread 'timeapp::tests::test_tsdec_verbose_cli_stdin' (1053) panicked at src/timeapp.rs:267:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- timeapp::tests::test_tsenc_cli_stdin stdout ----

thread 'timeapp::tests::test_tsenc_cli_stdin' (1055) panicked at src/timeapp.rs:320:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- urlapp::tests::test_urlenc_cli_arg stdout ----

thread 'urlapp::tests::test_urlenc_cli_arg' (1058) panicked at src/urlapp.rs:161:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- urlapp::tests::test_urlenc_cli_arg_custom stdout ----

thread 'urlapp::tests::test_urlenc_cli_arg_custom' (1059) panicked at src/urlapp.rs:181:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- urlapp::tests::test_urlenc_cli_arg_exclude stdout ----

thread 'urlapp::tests::test_urlenc_cli_arg_exclude' (1060) panicked at src/urlapp.rs:171:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- urlapp::tests::test_urlenc_stdin stdout ----

thread 'urlapp::tests::test_urlenc_stdin' (1061) panicked at src/urlapp.rs:191:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- xorapp::tests::test_hex_key_cli stdout ----

thread 'xorapp::tests::test_hex_key_cli' (1063) panicked at src/xorapp.rs:59:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }

---- xorapp::tests::test_key_file_cli_stdin stdout ----

thread 'xorapp::tests::test_key_file_cli_stdin' (1064) panicked at src/xorapp.rs:78:14:
Could not run binary: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rsbkb/9cd5b9a6b233b10d/out/rsbkb" }) }


failures:
    baseapp::tests::test_base_cli_arg
    baseapp::tests::test_base_cli_arg_from_to
    baseapp::tests::test_base_cli_arg_to
    baseapp::tests::test_base_cli_no_radix
    baseapp::tests::test_base_cli_stdin
    bgrepapp::tests::test_cli
    bgrepapp::tests::test_cli_multiple
    bgrepapp::tests::test_recursive
    escapeapp::tests::test_base_escape_arg_auto
    escapeapp::tests::test_base_escape_stdin_auto
    escapeapp::tests::test_base_escape_stdin_auto_multiline
    escapeapp::tests::test_base_escape_stdin_bash
    escapeapp::tests::test_base_escape_stdin_bash_single
    escapeapp::tests::test_base_escape_stdin_no_detect
    escapeapp::tests::test_base_escape_stdin_posix_shell
    escapeapp::tests::test_base_escape_stdin_single
    escapeapp::tests::test_base_escape_stdin_single_noquote
    hexapp::tests::test_hex_cli_arg
    hexapp::tests::test_hex_cli_stdin
    hexapp::tests::test_unhex_cli_arg
    hexapp::tests::test_unhex_cli_stdin
    hexapp::tests::test_unhex_cli_stdin_hexonly
    hexapp::tests::test_unhex_cli_stdin_strict
    sliceapp::tests::test_cli_file
    sliceapp::tests::test_cli_stdin
    timeapp::tests::test_tsdec_verbose_cli_stdin
    timeapp::tests::test_tsenc_cli_stdin
    urlapp::tests::test_urlenc_cli_arg
    urlapp::tests::test_urlenc_cli_arg_custom
    urlapp::tests::test_urlenc_cli_arg_exclude
    urlapp::tests::test_urlenc_stdin
    xorapp::tests::test_hex_key_cli
    xorapp::tests::test_key_file_cli_stdin

test result: FAILED. 29 passed; 33 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin rsbkb`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@ProducerMatt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608035

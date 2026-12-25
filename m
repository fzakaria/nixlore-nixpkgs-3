From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustplayer
Date: Fri, 25 Dec 2026 13:14:44 +0000
Message-ID: <607211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607211
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

install rustplayer

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357982117

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p0p33f15xj8cs3ylgm2q86pqklb3dmsg-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/61v05n9wffg1wx8nq217nd3d46ggj9ii-dynamic-lib.patch
patching file thirdparty/ffmpeg-decoder-rs/Cargo.toml
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/rustplayer-1.1.2-unstable-2024-07-14-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[92m   Compiling[0m libc v0.2.150
[1m[92m   Compiling[0m cfg-if v1.0.0
[1m[92m   Compiling[0m proc-macro2 v1.0.69
[1m[92m   Compiling[0m unicode-ident v1.0.12
[1m[92m   Compiling[0m autocfg v1.1.0
[1m[92m   Compiling[0m pkg-config v0.3.27
[1m[92m   Compiling[0m log v0.4.20
[1m[92m   Compiling[0m parking_lot_core v0.9.9
[1m[92m   Compiling[0m smallvec v1.11.1
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m syn v1.0.109
[1m[92m   Compiling[0m once_cell v1.18.0
[1m[92m   Compiling[0m lock_api v0.4.11
[1m[92m   Compiling[0m pin-project-lite v0.2.13
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m glob v0.3.1
[1m[92m   Compiling[0m bytes v1.5.0
[1m[92m   Compiling[0m futures-core v0.3.29
[1m[92m   Compiling[0m itoa v1.0.9
[1m[92m   Compiling[0m tinyvec_macros v0.1.1
[1m[92m   Compiling[0m memchr v2.6.4
[1m[92m   Compiling[0m tinyvec v1.6.0
[1m[92m   Compiling[0m clang-sys v1.6.1
[1m[92m   Compiling[0m quote v1.0.33
[1m[92m   Compiling[0m cc v1.0.83
[1m[92m   Compiling[0m syn v2.0.39
[1m[92m   Compiling[0m minimal-lexical v0.2.1
[1m[92m   Compiling[0m futures-task v0.3.29
[1m[92m   Compiling[0m regex-syntax v0.8.2
[1m[92m   Compiling[0m signal-hook-registry v1.4.1
[1m[92m   Compiling[0m mio v0.8.9
[1m[92m   Compiling[0m parking_lot v0.12.1
[1m[92m   Compiling[0m socket2 v0.5.5
[1m[92m   Compiling[0m num_cpus v1.16.0
[1m[92m   Compiling[0m openssl-sys v0.9.95
[1m[92m   Compiling[0m nom v7.1.3
[1m[92m   Compiling[0m libloading v0.7.4
[1m[92m   Compiling[0m tracing-core v0.1.32
[1m[92m   Compiling[0m alsa-sys v0.3.1
[1m[92m   Compiling[0m slab v0.4.9
[1m[92m   Compiling[0m indexmap v1.9.3
[1m[92m   Compiling[0m encoding_rs v0.8.33
[1m[92m   Compiling[0m futures-util v0.3.29
[1m[92m   Compiling[0m foreign-types-shared v0.1.1
[1m[92m   Compiling[0m bytemuck v1.14.0
[1m[92m   Compiling[0m lazy_static v1.4.0
[1m[92m   Compiling[0m bindgen v0.64.0
[1m[92m   Compiling[0m regex-automata v0.4.3
[1m[92m   Compiling[0m arrayvec v0.7.4
[1m[92m   Compiling[0m openssl v0.10.59
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m http v0.2.9
[1m[92m   Compiling[0m symphonia-core v0.5.3
[1m[92m   Compiling[0m foreign-types v0.3.2
[1m[92m   Compiling[0m cexpr v0.6.0
[1m[92m   Compiling[0m tracing v0.1.40
[1m[92m   Compiling[0m regex v1.10.2
[1m[92m   Compiling[0m peeking_take_while v0.1.2
[1m[92m   Compiling[0m futures-channel v0.3.29
[1m[92m   Compiling[0m shlex v1.2.0
[1m[92m   Compiling[0m hashbrown v0.12.3
[1m[92m   Compiling[0m tokio-macros v2.1.0
[1m[92m   Compiling[0m openssl-macros v0.1.1
[1m[92m   Compiling[0m bitflags v2.4.1
[1m[92m   Compiling[0m futures-sink v0.3.29
[1m[92m   Compiling[0m serde v1.0.192
[1m[92m   Compiling[0m signal-hook v0.3.17
[1m[92m   Compiling[0m rustc-hash v1.1.0
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m httparse v1.8.0
[1m[92m   Compiling[0m native-tls v0.2.11
[1m[92m   Compiling[0m lazycell v1.3.0
[1m[92m   Compiling[0m tokio v1.33.0
[1m[92m   Compiling[0m symphonia-metadata v0.5.3
[1m[92m   Compiling[0m nix v0.24.3
[1m[92m   Compiling[0m openssl-probe v0.1.5
[1m[92m   Compiling[0m try-lock v0.2.4
[1m[92m   Compiling[0m cpal v0.15.2
[1m[92m   Compiling[0m thiserror v1.0.50
[1m[92m   Compiling[0m byteorder v1.5.0
[1m[92m   Compiling[0m percent-encoding v2.3.0
[1m[92m   Compiling[0m ogg v0.8.0
[1m[92m   Compiling[0m form_urlencoded v1.2.0
[1m[92m   Compiling[0m want v0.3.1
[1m[92m   Compiling[0m alsa v0.7.1
[1m[92m   Compiling[0m symphonia-bundle-mp3 v0.5.3
[1m[92m   Compiling[0m thiserror-impl v1.0.50
[1m[92m   Compiling[0m http-body v0.4.5
[1m[92m   Compiling[0m backtrace v0.3.69
[1m[92m   Compiling[0m unicode-normalization v0.1.22
[1m[92m   Compiling[0m socket2 v0.4.10
[1m[92m   Compiling[0m getrandom v0.2.11
[1m[92m   Compiling[0m serde_json v1.0.108
[1m[92m   Compiling[0m failure_derive v0.1.8
[1m[92m   Compiling[0m ryu v1.0.15
[1m[92m   Compiling[0m adler v1.0.2
[1m[92m   Compiling[0m gimli v0.28.0
[1m[92m   Compiling[0m unicode-bidi v0.3.13
[1m[92m   Compiling[0m dasp_sample v0.11.0
[1m[92m   Compiling[0m unicode-xid v0.2.4
[1m[92m   Compiling[0m tower-service v0.3.2
[1m[92m   Compiling[0m httpdate v1.0.3
[1m[92m   Compiling[0m tokio-util v0.7.10
[1m[92m   Compiling[0m tokio-native-tls v0.3.1
[1m[92m   Compiling[0m idna v0.4.0
[1m[92m   Compiling[0m synstructure v0.12.6
[1m[92m   Compiling[0m h2 v0.3.21
[1m[92m   Compiling[0m miniz_oxide v0.7.1
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m signal-hook-mio v0.2.3
[1m[92m   Compiling[0m symphonia v0.5.3
[1m[92m   Compiling[0m lewton v0.10.2
[1m[92m   Compiling[0m object v0.32.1
[1m[92m   Compiling[0m aho-corasick v1.1.2
[1m[92m   Compiling[0m rustc-demangle v0.1.23
[1m[92m   Compiling[0m ffmpeg-sys-next v6.0.1 (https://github.com/KetaDotCC/rust-ffmpeg-sys.git?branch=master#08917993)
[1m[92m   Compiling[0m addr2line v0.21.0
[1m[92m   Compiling[0m ppv-lite86 v0.2.17
[1m[92m   Compiling[0m claxon v0.4.3
[1m[92m   Compiling[0m hound v3.5.1
[1m[92m   Compiling[0m rodio v0.17.3
[1m[92m   Compiling[0m rand_chacha v0.3.1
[1m[92m   Compiling[0m hyper v0.14.27
[1m[92m   Compiling[0m crossterm v0.25.0
[1m[92m   Compiling[0m serde_urlencoded v0.7.1
[1m[92m   Compiling[0m url v2.4.1
[1m[92m   Compiling[0m dirs-sys v0.3.7
[1m[92m   Compiling[0m hyper-tls v0.5.0
[1m[92m   Compiling[0m rustplayer v1.1.2 (/build/source)
[1m[92m   Compiling[0m unicode-segmentation v1.10.1
[1m[92m   Compiling[0m unicode-width v0.1.11
[1m[92m   Compiling[0m cassowary v0.3.0
[1m[92m   Compiling[0m mime v0.3.17
[1m[92m   Compiling[0m pathdiff v0.2.1
[1m[92m   Compiling[0m base64 v0.21.5
[1m[92m   Compiling[0m ipnet v2.9.0
[1m[92m   Compiling[0m tui v0.19.0
[1m[92m   Compiling[0m open v2.1.3
[1m[92m   Compiling[0m reqwest v0.11.22
[1m[92m   Compiling[0m ffmpeg-decoder v0.1.3 (/build/source/thirdparty/ffmpeg-decoder-rs)
[1m[91merror[E0609][0m[1m: no field `nb_streams` on type `&AVFormatContext`[0m
   [1m[94m--> [0mthirdparty/ffmpeg-decoder-rs/src/decoder.rs:357:65
    [1m[94m|[0m
[1m[94m357[0m [1m[94m|[0m         let num_streams = unsafe { self.inner.as_ref().unwrap().nb_streams };
    [1m[94m|[0m                                                                 [1m[91m^^^^^^^^^^[0m [1m[91munknown field[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mnote[0m: available field is: `_address`

[1m[91merror[E0609][0m[1m: no field `streams` on type `&AVFormatContext`[0m
   [1m[94m--> [0mthirdparty/ffmpeg-decoder-rs/src/decoder.rs:358:61
    [1m[94m|[0m
[1m[94m358[0m [1m[94m|[0m         let streams = unsafe { self.inner.as_ref().unwrap().streams };
    [1m[94m|[0m                                                             [1m[91m^^^^^^^[0m [1m[91munknown field[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mnote[0m: available field is: `_address`

[1m[92m   Compiling[0m dirs v4.0.0
[1mFor more information about this error, try `rustc --explain E0609`.[0m
[1m[91merror[0m: could not compile `ffmpeg-decoder` (lib) due to 2 previous errors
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

@oluceps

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607211

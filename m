From: "KingRocco21" <KingRocco21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mission-center
Date: Sat, 26 Dec 2026 00:18:45 +0000
Message-ID: <607453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607453
X-GitHub-Login: KingRocco21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Attempt to build mission-center

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358705589

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/wab27y29ff1njc5h0wgqp1v0gizq6l1i-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
/build/source/build/subprojects/magpie/src/debug/build/native/nvtop-src /build/source
patching file include/libdrm/amdgpu.h
patching file include/libdrm/amdgpu_drm.h
patching file src/extract_gpuinfo_amdgpu.c
patching file src/extract_gpuinfo_ascend.c
patching file src/extract_gpuinfo_intel.c
patching file src/extract_gpuinfo_ixml.c
patching file src/extract_gpuinfo_metax.c
patching file src/extract_gpuinfo_msm.c
patching file src/extract_gpuinfo_nvidia.c
patching file src/extract_gpuinfo_panfrost.c
patching file src/extract_gpuinfo_panthor.c
patching file src/extract_gpuinfo_radeon.c
patching file src/extract_gpuinfo_tenstorrent.c
patching file src/extract_gpuinfo_tpu.c
patching file src/extract_gpuinfo_v3d.c
patching file src/extract_npuinfo_rockchip.c
patching file src/extract_gpuinfo_amdgpu.c
Hunk #1 succeeded at 705 (offset -6 lines).
patching file src/extract_gpuinfo_msm_utils.c
Hunk #2 FAILED at 25.
1 out of 2 hunks FAILED -- saving rejects to file src/extract_gpuinfo_msm_utils.c.rej
patching file src/extract_gpuinfo_panfrost_utils.c
patching file src/extract_gpuinfo_panthor_utils.c
patching file src/extract_gpuinfo_intel_i915.c
patching file include/linux/kcmp.h
patching file src/extract_gpuinfo_msm_utils.c
Hunk #1 succeeded at 20 with fuzz 1.
patching file include/libdrm/msm_drm.h
patching file src/extract_gpuinfo_amdgpu.c
patching file src/extract_gpuinfo_msm.c
patching file src/mali_common.h
patching file include/xf86drm.h
/build/source
patching script interpreter paths in /build/source/subprojects/magpie/platform-linux/hwdb/generate_hwdb.py
/build/source/subprojects/magpie/platform-linux/hwdb/generate_hwdb.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/bin/python3"
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0 --libdir=/nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/lib --libexecdir=/nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/libexec --bindir=/nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/bin --sbindir=/nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/sbin --includedir=/nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/include --mandir=/nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/share/man --infodir=/nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/share/info --localedir=/nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
[1mThe Meson build system[0m
Version: 1.12.1
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mmissioncenter[0m
Project version: [1m1.2.0[0m
C compiler for the host machine: [1mgcc[0m (gcc 16.2.0 "gcc (GCC) 16.2.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.46.1
Rust compiler for the host machine: [1mrustc -C linker=gcc[0m (rustc 1.100.1 "1.100.1")
Rust linker for the host machine: [1m[0m ld.bfd 2.46.1
Host machine cpu family: [1maarch64[0m
Host machine cpu: [1maarch64[0m

Executing subproject [1mmagpie[0m for machine: [1mhost[0m 

magpie| Project name: [1mmagpie[0m
magpie| Project version: [1m1.2.0[0m
magpie| C compiler for the host machine: [1mgcc[0m (gcc 16.2.0 "gcc (GCC) 16.2.0")
magpie| C linker for the host machine: [1mgcc[0m ld.bfd 2.46.1
magpie| Rust compiler for the host machine: [1mrustc -C linker=gcc[0m (rustc 1.100.1 "1.100.1")
magpie| Rust linker for the host machine: [1m[0m ld.bfd 2.46.1
magpie| Program [1mcargo[0m found: [1;32mYES[0m (/nix/store/4lh187qnq81bf2p289iw9irs49qibrdw-cargo-1.100.1/bin/cargo)
magpie| Program [1mcmake[0m found: [1;32mYES[0m (/nix/store/kfkc4zgb7ww615c5kgpx3bybxbp8ar9c-cmake-4.5.1/bin/cmake)
magpie| Found pkg-config: [1;32mYES[0m [1m(/nix/store/mr5mm763pqdjl44mi7jp70inrk46ddqg-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
magpie| Run-time dependency [1mlibdrm[0m found: [1;32mYES[0m [36m2.4.134[0m
magpie| Run-time dependency [1mgbm[0m found: [1;32mYES[0m [36m26.3.1[0m
magpie| Run-time dependency [1mlibudev[0m found: [1;32mYES[0m [36m262[0m
magpie| Program [1mpatch[0m found: [1;32mYES[0m (/nix/store/26mvgdvz9nb0llpvmfcvz2zrgqa0l4s4-patch-2.8.1/bin/patch)
magpie| Program [1mgenerate_hwdb.py[0m found: [1;32mYES[0m (/build/source/subprojects/magpie/platform-linux/hwdb/generate_hwdb.py)
magpie| Build targets in project: [1m2[0m
magpie| Subproject [1mmagpie[0m finished.

Program [1mmsgfmt[0m found: [1;32mYES[0m (/nix/store/nma1y5s9p0vcr4hdpm7s3n8x6i6ag6z3-gettext-1.0/bin/msgfmt)
Program [1mdesktop-file-validate[0m found: [1;32mYES[0m (/nix/store/npcrx3nbava425hbrh41sgy598k8357x-desktop-file-utils-0.28/bin/desktop-file-validate)
Program [1mglib-compile-schemas[0m found: [1;32mYES[0m (/nix/store/sxcvhgz5j8zpk0n891144g27ql1z32mj-glib-2.90.1-dev/bin/glib-compile-schemas)
Program [1mmsginit[0m found: [1;32mYES[0m (/nix/store/nma1y5s9p0vcr4hdpm7s3n8x6i6ag6z3-gettext-1.0/bin/msginit)
Program [1mmsgmerge[0m found: [1;32mYES[0m (/nix/store/nma1y5s9p0vcr4hdpm7s3n8x6i6ag6z3-gettext-1.0/bin/msgmerge)
Program [1mxgettext[0m found: [1;32mYES[0m (/nix/store/nma1y5s9p0vcr4hdpm7s3n8x6i6ag6z3-gettext-1.0/bin/xgettext)
Program [1mblueprint-compiler[0m found: [1;32mYES[0m (/nix/store/8cnmpzk956azb5zdli3y2m0r0kyi89d0-blueprint-compiler-0.22.2/bin/blueprint-compiler)
Found pkg-config: [1;32mYES[0m [1m(/nix/store/mr5mm763pqdjl44mi7jp70inrk46ddqg-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.90.1[0m
Program [1m/nix/store/sxcvhgz5j8zpk0n891144g27ql1z32mj-glib-2.90.1-dev/bin/glib-compile-resources[0m found: [1;32mYES[0m (/nix/store/sxcvhgz5j8zpk0n891144g27ql1z32mj-glib-2.90.1-dev/bin/glib-compile-resources)
Run-time dependency [1mlibudev[0m found: [1;32mYES[0m [36m262[0m
Configuring [1mconfig.rs[0m using configuration
Program [1mcargo[0m found: [1;32mYES[0m (/nix/store/4lh187qnq81bf2p289iw9irs49qibrdw-cargo-1.100.1/bin/cargo)
Dependency [1mgio-2.0[0m for [1mhost[0m machine found: [1;32mYES[0m [36m2.90.1[0m [1;34m(cached)[0m
Program [1m/nix/store/sxcvhgz5j8zpk0n891144g27ql1z32mj-glib-2.90.1-dev/bin/glib-compile-schemas[0m found: [1;32mYES[0m (/nix/store/sxcvhgz5j8zpk0n891144g27ql1z32mj-glib-2.90.1-dev/bin/glib-compile-schemas)
Program [1mgtk4-update-icon-cache[0m found: [1;32mYES[0m (/nix/store/01hc2haik57mhxyq051w8zf8gagb2ixw-gtk4-4.24.1/bin/gtk4-update-icon-cache)
Program [1mupdate-desktop-database[0m found: [1;32mYES[0m (/nix/store/npcrx3nbava425hbrh41sgy598k8357x-desktop-file-utils-0.28/bin/update-desktop-database)
Build targets in project: [1m55[0m

missioncenter [36m1.2.0[0m

  [1mSubprojects (for host machine)[0m
    magpie       : [1;32mYES[0m

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/bin
    buildtype    : plain
    includedir   : /nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/include
    infodir      : /nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/share/info
    libdir       : /nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/lib
    libexecdir   : /nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/libexec
    localedir    : /nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/share/locale
    mandir       : /nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/share/man
    prefix       : /nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0
    sbindir      : /nix/store/mac4c2axpg4z3jsw9i2mqar32mr5vp3b-mission-center-1.2.0/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/nsg8hvbyi5ywlz4pf4skhwqv3lcsdyrn-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j2
[1/52] Generating subprojects/magpie/platform-linux/hwdb/hwdb with a custom command
[1/52] Generating subprojects/magpie/src/cargo-build with a custom command
   Compiling proc-macro2 v1.0.107
   Compiling unicode-ident v1.0.24
   Compiling quote v1.0.47
   Compiling cfg-if v1.0.4
   Compiling memchr v2.8.3
   Compiling syn v2.0.119
   Compiling libc v0.2.187
   Compiling syn v3.0.2
   Compiling bitflags v2.13.1
   Compiling regex-syntax v0.8.11
   Compiling pin-project-lite v0.2.17
   Compiling crossbeam-utils v0.8.22
   Compiling once_cell v1.21.4
   Compiling find-msvc-tools v0.1.9
   Compiling shlex v2.0.1
   Compiling cc v1.3.0
   Compiling fastrand v2.5.0
   Compiling serde_derive v1.0.229
   Compiling bytes v1.12.1
   Compiling equivalent v1.0.2
   Compiling hashbrown v0.17.1
   Compiling futures-core v0.3.33
   Compiling rustix v1.1.4
   Compiling indexmap v2.14.0
   Compiling aho-corasick v1.1.4
   Compiling linux-raw-sys v0.12.1
   Compiling serde_core v1.0.229
   Compiling regex-automata v0.4.16
   Compiling parking v2.2.1
   Compiling anyhow v1.0.104
   Compiling concurrent-queue v2.5.0
   Compiling serde v1.0.229
   Compiling crossbeam-epoch v0.9.20
   Compiling lazy_static v1.5.0
   Compiling winnow v1.0.4
   Compiling autocfg v1.5.1
   Compiling crossbeam-deque v0.8.7
   Compiling fnv v1.0.7
   Compiling smallvec v1.15.2
   Compiling log v0.4.33
   Compiling futures-io v0.3.33
   Compiling thiserror v2.0.19
   Compiling semver v1.0.28
   Compiling either v1.16.0
   Compiling itertools v0.14.0
   Compiling rustc_version v0.4.1
   Compiling toml_parser v1.1.2+spec-1.1.0
   Compiling event-listener v5.4.1
   Compiling thiserror-impl v2.0.19
   Compiling toml_datetime v1.1.1+spec-1.1.0
   Compiling getrandom v0.4.3
   Compiling toml_edit v0.25.13+spec-1.1.0
   Compiling event-listener-strategy v0.5.4
   Compiling logos-codegen v0.15.1
   Compiling prost-derive v0.14.4
   Compiling errno v0.3.14
   Compiling enumflags2_derive v0.7.12
   Compiling parking_lot_core v0.9.12
   Compiling heck v0.5.0
   Compiling slab v0.4.12
   Compiling prost v0.14.4
   Compiling signal-hook-registry v1.4.8
   Compiling proc-macro-crate v3.5.0
   Compiling zvariant_utils v3.5.0
   Compiling getrandom v0.2.17
   Compiling tracing-core v0.1.36
   Compiling displaydoc v0.2.6
   Compiling beef v0.5.2
   Compiling scopeguard v1.2.0
   Compiling lock_api v0.4.14
   Compiling tinystr v0.8.3
   Compiling zvariant_derive v5.13.1
   Compiling tempfile v3.27.0
   Compiling prost-types v0.14.4
   Compiling futures-lite v2.6.1
   Compiling logos-codegen v0.16.1
   Compiling ring v0.17.14
   Compiling miette-derive v7.6.0
   Compiling typenum v1.20.1
   Compiling unicode-width v0.1.14
   Compiling endi v1.1.1
   Compiling miette v7.6.0
   Compiling hybrid-array v0.4.13
   Compiling logos-derive v0.16.1
   Compiling parking_lot v0.12.5
   Compiling logos-derive v0.15.1
   Compiling unic-langid-impl v0.9.6
   Compiling async-channel v2.5.0
   Compiling async-io v2.6.0
   Compiling prettyplease v0.2.37
   Compiling foldhash v0.1.5
   Compiling zeroize v1.9.0
   Compiling itoa v1.0.18
   Compiling rayon-core v1.13.0
   Compiling rustls-pki-types v1.15.0
   Compiling hashbrown v0.15.5
   Compiling unic-langid v0.9.6
   Compiling logos v0.15.1
   Compiling logos v0.16.1
   Compiling regex v1.13.1
   Compiling enumflags2 v0.7.12
   Compiling polling v3.11.0
   Compiling socket2 v0.6.5
   Compiling mio v1.2.2
   Compiling tokio-macros v2.7.1
   Compiling fixedbitset v0.5.7
   Compiling httparse v1.10.1
   Compiling hex v0.4.3
   Compiling async-task v4.7.1
   Compiling utf8parse v0.2.2
   Compiling untrusted v0.9.0
   Compiling crc32fast v1.5.0
   Compiling crunchy v0.2.4
   Compiling pkg-config v0.3.33
   Compiling anstyle-parse v1.0.0
   Compiling petgraph v0.8.3
   Compiling tokio v1.53.1
   Compiling zvariant v5.13.1
   Compiling protox-parse v0.9.0
   Compiling prost-reflect v0.16.5
   Compiling crypto-common v0.2.2
   Compiling block-buffer v0.12.1
   Compiling memoffset v0.6.5
   Compiling tracing-attributes v0.1.31
   Compiling bstr v1.13.0
   Compiling same-file v1.0.6
   Compiling is_terminal_polyfill v1.70.2
   Compiling syn v1.0.109
   Compiling simd-adler32 v0.3.10
   Compiling multimap v0.10.1
   Compiling drm-sys v0.8.1
   Compiling anstyle-query v1.1.5
   Compiling tiny-keccak v2.0.2
   Compiling portable-atomic v1.14.0
   Compiling rustc-hash v2.1.3
   Compiling rustls v0.23.42
   Compiling zmij v1.0.23
   Compiling temp-dir v0.1.16
   Compiling colorchoice v1.0.5
   Compiling adler2 v2.0.1
   Compiling anstyle v1.0.14
   Compiling atomic-waker v1.1.2
   Compiling const-oid v0.10.2
   Compiling cfg_aliases v0.2.2
   Compiling nix v0.31.3
   Compiling digest v0.11.3
   Compiling anstream v1.0.0
   Compiling piper v0.2.5
   Compiling miniz_oxide v0.8.9
   Compiling gettext-sys v0.26.0
   Compiling type-map v0.5.1
   Compiling prost-build v0.14.4
   Compiling tracing v0.1.44
   Compiling rayon v1.12.0
   Compiling walkdir v2.5.0
   Compiling globset v0.4.19
   Compiling protox v0.9.1
   Compiling zbus_names v4.3.4
   Compiling async-signal v0.2.14
   Compiling rustls-webpki v0.103.13
   Compiling http v1.4.2
   Compiling async-lock v3.4.2
   Compiling cpufeatures v0.3.0
   Compiling filetime v0.2.29
   Compiling bytemuck_derive v1.11.0
   Compiling vcpkg v0.2.15
   Compiling rustix v0.38.44
   Compiling subtle v2.6.1
   Compiling drm-fourcc v2.2.0
   Compiling base64 v0.22.1
   Compiling siphasher v1.0.3
   Compiling serde_json v1.0.151
   Compiling linux-raw-sys v0.9.4
   Compiling futures-sink v0.3.33
   Compiling futures-channel v0.3.33
   Compiling ureq-proto v0.6.0
   Compiling phf_shared v0.14.0
   Compiling bytemuck v1.25.2
   Compiling libsqlite3-sys v0.38.1
   Compiling sha2 v0.11.0
   Compiling async-process v2.5.0
   Compiling flate2 v1.1.9
   Compiling zbus_macros v5.18.0
   Compiling ignore v0.4.31
   Compiling magpie-types v1.2.0 (/build/source/subprojects/magpie/types)
   Compiling intl-memoizer v0.5.3
   Compiling blocking v1.6.2
   Compiling async-executor v1.14.0
   Compiling intl_pluralrules v7.0.2
   Compiling fluent-langneg v0.13.1
   Compiling webpki-roots v1.0.9
   Compiling strum_macros v0.28.0
   Compiling async-broadcast v0.7.2
   Compiling fluent-syntax v0.12.0
   Compiling xattr v1.6.1
   Compiling uuid v1.24.0
   Compiling terminal_size v0.4.4
   Compiling ordered-stream v0.2.0
   Compiling jobserver v0.1.35
   Compiling is-terminal v0.4.17
   Compiling async-recursion v1.1.1
   Compiling futures-macro v0.3.33
   Compiling serde_repr v0.1.21
   Compiling async-trait v0.1.91
   Compiling self_cell v1.3.0
   Compiling shell-escape v0.1.5
   Compiling thiserror v1.0.69
   Compiling percent-encoding v2.3.2
   Compiling foldhash v0.2.0
   Compiling unicode-width v0.2.2
   Compiling option-ext v0.2.0
   Compiling clap_lex v1.1.0
   Compiling strsim v0.11.1
   Compiling linux-raw-sys v0.4.15
   Compiling zerocopy v0.8.55
   Compiling futures-task v0.3.33
   Compiling gbm-sys v0.4.0
   Compiling bitflags v1.3.2
   Compiling version_check v0.9.5
   Compiling utf8-zero v0.8.1
   Compiling ureq v3.3.0
   Compiling ahash v0.8.12
   Compiling nix v0.22.3
   Compiling futures-util v0.3.33
   Compiling clap_builder v4.6.2
   Compiling dirs-sys v0.4.1
   Compiling zbus v5.18.0
   Compiling cargo-util v0.2.30
   Compiling fluent-bundle v0.16.0
   Compiling colored v1.9.4
   Compiling uuid v0.8.2
   Compiling tar v0.4.46
   Compiling strum v0.28.0
   Compiling bmart-derive v0.1.4
   Compiling const-random-macro v0.1.16
   Compiling phf_generator v0.14.0
   Compiling drm-ffi v0.9.1
   Compiling sysinfo v0.29.11
   Compiling locale_config v0.3.0
   Compiling clap_derive v4.6.3
   Compiling cmake v0.1.58
   Compiling thiserror-impl v1.0.69
   Compiling libloading v0.8.9
   Compiling arrayvec v0.7.8
   Compiling ash v0.38.0+1.3.281
   Compiling khronos-egl v6.0.0
   Compiling uucore v0.9.0
   Compiling triggered v0.1.3
   Compiling bmart v0.2.12
   Compiling vte v0.15.0
   Compiling nng-c-sys v1.11.1
   Compiling clap v4.6.3
   Compiling gettext-rs v0.7.7
   Compiling drm v0.14.1
   Compiling phf_macros v0.14.0
   Compiling const-random v0.1.18
   Compiling magpie-platform-linux v1.2.0 (/build/source/subprojects/magpie/platform-linux)
   Compiling fluent v0.17.0
   Compiling hashlink v0.12.1
   Compiling dirs v5.0.1
   Compiling futures-executor v0.3.33
   Compiling os_display v0.1.4
   Compiling rustix-openpty v0.2.0
   Compiling bitcode_derive v0.6.9
   Compiling uucore_procs v0.9.0
   Compiling ini_core v0.2.0
   Compiling signal-hook v0.4.4
   Compiling fallible-iterator v0.3.0
   Compiling xdg v2.5.2
   Compiling fallible-streaming-iterator v0.1.9
   Compiling jiff-core v0.1.0
   Compiling freedesktop-icons v0.4.0
   Compiling jiff v0.2.34
   Compiling rusqlite v0.40.1
   Compiling bitcode v0.6.9
   Compiling virtual-terminal v0.1.5
   Compiling gbm v0.18.0
   Compiling magpie-platform v1.2.0 (/build/source/subprojects/magpie/platform)
   Compiling futures v0.3.33
error: failed to run custom build command for `magpie-platform-linux v1.2.0 (/build/source/subprojects/magpie/platform-linux)`

Caused by:
  process didn't exit successfully: `/build/source/build/subprojects/magpie/src/debug/build/magpie-platform-linux/cd802dfcb5f63420/out/build_script_build` (exit status: 1)
  --- stderr
  Error: Io(Custom { kind: Uncategorized, error: "failed to lookup address information: Temporary failure in name resolution" })
warning: build failed, waiting for other jobs to finish...
[50/52] Generating resources/missioncenter_gresource with a custom command
FAILED: [code=101] subprojects/magpie/src/missioncenter-magpie 
/nix/store/mwcsb6byym2vjz1vy8996ii7pf7hnfds-bash-5.3p20/bin/sh -c 'env CARGO_HOME=/build/source/build/subprojects/magpie/cargo-home env RUSTFLAGS="" env MC_PATCH_BINARY=/nix/store/26mvgdvz9nb0llpvmfcvz2zrgqa0l4s4-patch-2.8.1/bin/patch /nix/store/4lh187qnq81bf2p289iw9irs49qibrdw-cargo-1.100.1/bin/cargo build --manifest-path /build/source/subprojects/magpie/Cargo.toml --target-dir /build/source/build/subprojects/magpie/src && cp /build/source/build/subprojects/magpie/src/debug/magpie subprojects/magpie/src/missioncenter-magpie'
ninja: build stopped: subcommand failed.
```

### Additional context

It seems like some change to nixpkgs broke the package's method for avoiding downloads at build time.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0-cachyos, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/ylp7amg8n56i7r2f183sl0c558wgyir1-source`


### Notify maintainers

@GaetanLepage 
@getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607453

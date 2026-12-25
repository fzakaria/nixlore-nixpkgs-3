From: "kyv001" <kyv001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mission-center
Date: Fri, 25 Dec 2026 13:18:48 +0000
Message-ID: <607214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607214
X-GitHub-Login: kyv001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. run `nix build nixpkgs#mission-center`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358600525

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wab27y29ff1njc5h0wgqp1v0gizq6l1i-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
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
/build/source/subprojects/magpie/platform-linux/hwdb/generate_hwdb.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3"
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0 --libdir=/nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/lib --libexecdir=/nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/libexec --bindir=/nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/bin --sbindir=/nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/sbin --includedir=/nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/include --mandir=/nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/share/man --infodir=/nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/share/info --localedir=/nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
The Meson build system
Version: 1.12.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: missioncenter
Project version: 1.2.0
C compiler for the host machine: gcc (gcc 16.2.0 "gcc (GCC) 16.2.0")
C linker for the host machine: gcc ld.bfd 2.46.1
Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.100.1 "1.100.1")
Rust linker for the host machine:  ld.bfd 2.46.1
Host machine cpu family: x86_64
Host machine cpu: x86_64

Executing subproject magpie for machine: host 

magpie| Project name: magpie
magpie| Project version: 1.2.0
magpie| C compiler for the host machine: gcc (gcc 16.2.0 "gcc (GCC) 16.2.0")
magpie| C linker for the host machine: gcc ld.bfd 2.46.1
magpie| Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.100.1 "1.100.1")
magpie| Rust linker for the host machine:  ld.bfd 2.46.1
magpie| Program cargo found: YES (/nix/store/iqlnslasiklamy4r7i1wxm187b4z4lms-cargo-1.100.1/bin/cargo)
magpie| Program cmake found: YES (/nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake)
magpie| Found pkg-config: YES (/nix/store/9q4yhs04ai1nvsndx8mhx3w0izg3v05p-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
magpie| Run-time dependency libdrm found: YES 2.4.134
magpie| Run-time dependency gbm found: YES 26.3.1
magpie| Run-time dependency libudev found: YES 262
magpie| Program patch found: YES (/nix/store/r1b90c73ixpn83rkqnvsk39vf3y5biwg-patch-2.8.1/bin/patch)
magpie| Program generate_hwdb.py found: YES (/build/source/subprojects/magpie/platform-linux/hwdb/generate_hwdb.py)
magpie| Build targets in project: 2
magpie| Subproject magpie finished.

Program msgfmt found: YES (/nix/store/ggw33wm4hvymg7ixd0h6y88w0rjvypaz-gettext-1.0/bin/msgfmt)
Program desktop-file-validate found: YES (/nix/store/w2x463p9cv8ha78cpmrhy3ig97li26fy-desktop-file-utils-0.28/bin/desktop-file-validate)
Program glib-compile-schemas found: YES (/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-schemas)
Program msginit found: YES (/nix/store/ggw33wm4hvymg7ixd0h6y88w0rjvypaz-gettext-1.0/bin/msginit)
Program msgmerge found: YES (/nix/store/ggw33wm4hvymg7ixd0h6y88w0rjvypaz-gettext-1.0/bin/msgmerge)
Program xgettext found: YES (/nix/store/ggw33wm4hvymg7ixd0h6y88w0rjvypaz-gettext-1.0/bin/xgettext)
Program blueprint-compiler found: YES (/nix/store/al02fhmdbrq848lirimrvbjs825iiygf-blueprint-compiler-0.22.2/bin/blueprint-compiler)
Found pkg-config: YES (/nix/store/9q4yhs04ai1nvsndx8mhx3w0izg3v05p-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gio-2.0 found: YES 2.90.1
Program /nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-resources found: YES (/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-resources)
Run-time dependency libudev found: YES 262
Configuring config.rs using configuration
Program cargo found: YES (/nix/store/iqlnslasiklamy4r7i1wxm187b4z4lms-cargo-1.100.1/bin/cargo)
Dependency gio-2.0 for host machine found: YES 2.90.1 (cached)
Program /nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-schemas found: YES (/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-schemas)
Program gtk4-update-icon-cache found: YES (/nix/store/c1c61vb1hhws2vr6pjmk1xbp4vnv984j-gtk4-4.24.1/bin/gtk4-update-icon-cache)
Program update-desktop-database found: YES (/nix/store/w2x463p9cv8ha78cpmrhy3ig97li26fy-desktop-file-utils-0.28/bin/update-desktop-database)
Build targets in project: 55

missioncenter 1.2.0

  Subprojects (for host machine)
    magpie       : YES

  User defined options
    auto_features: enabled
    bindir       : /nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/bin
    buildtype    : plain
    includedir   : /nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/include
    infodir      : /nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/share/info
    libdir       : /nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/lib
    libexecdir   : /nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/libexec
    localedir    : /nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/share/locale
    mandir       : /nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/share/man
    prefix       : /nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0
    sbindir      : /nix/store/7lwbxvn29qyiyrl50cas7xv82q9kh1f6-mission-center-1.2.0/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/13dpfmrvdszfrfkb0piiqwngf66wgba3-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[0/52] Generating subprojects/magpie/src/cargo-build with a custom command
   Compiling proc-macro2 v1.0.107
   Compiling unicode-ident v1.0.24
   Compiling quote v1.0.47
   Compiling cfg-if v1.0.4
   Compiling memchr v2.8.3
   Compiling libc v0.2.187
   Compiling bitflags v2.13.1
   Compiling regex-syntax v0.8.11
   Compiling pin-project-lite v0.2.17
   Compiling once_cell v1.21.4
   Compiling crossbeam-utils v0.8.22
   Compiling shlex v2.0.1
   Compiling find-msvc-tools v0.1.9
   Compiling fastrand v2.5.0
   Compiling bytes v1.12.1
   Compiling futures-core v0.3.33
   Compiling hashbrown v0.17.1
   Compiling rustix v1.1.4
   Compiling cc v1.3.0
   Compiling equivalent v1.0.2
   Compiling serde_core v1.0.229
   Compiling linux-raw-sys v0.12.1
   Compiling parking v2.2.1
   Compiling anyhow v1.0.104
   Compiling lazy_static v1.5.0
   Compiling crossbeam-epoch v0.9.20
   Compiling serde v1.0.229
   Compiling winnow v1.0.4
   Compiling autocfg v1.5.1
   Compiling aho-corasick v1.1.4
   Compiling indexmap v2.14.0
   Compiling concurrent-queue v2.5.0
   Compiling log v0.4.33
   Compiling fnv v1.0.7
   Compiling crossbeam-deque v0.8.7
   Compiling syn v2.0.119
   Compiling syn v3.0.2
   Compiling smallvec v1.15.2
   Compiling futures-io v0.3.33
   Compiling thiserror v2.0.19
   Compiling either v1.16.0
   Compiling semver v1.0.28
   Compiling event-listener v5.4.1
   Compiling itertools v0.14.0
   Compiling toml_datetime v1.1.1+spec-1.1.0
   Compiling getrandom v0.4.3
   Compiling event-listener-strategy v0.5.4
   Compiling toml_parser v1.1.2+spec-1.1.0
   Compiling rustc_version v0.4.1
   Compiling errno v0.3.14
   Compiling slab v0.4.12
   Compiling heck v0.5.0
   Compiling parking_lot_core v0.9.12
   Compiling signal-hook-registry v1.4.8
   Compiling regex-automata v0.4.16
   Compiling logos-codegen v0.15.1
   Compiling getrandom v0.2.17
   Compiling tracing-core v0.1.36
   Compiling toml_edit v0.25.13+spec-1.1.0
   Compiling beef v0.5.2
   Compiling scopeguard v1.2.0
   Compiling lock_api v0.4.14
   Compiling ring v0.17.14
   Compiling futures-lite v2.6.1
   Compiling endi v1.1.1
   Compiling unicode-width v0.1.14
   Compiling typenum v1.20.1
   Compiling parking_lot v0.12.5
   Compiling async-channel v2.5.0
   Compiling async-io v2.6.0
   Compiling proc-macro-crate v3.5.0
   Compiling zeroize v1.9.0
   Compiling foldhash v0.1.5
   Compiling rayon-core v1.13.0
   Compiling itoa v1.0.18
   Compiling tempfile v3.27.0
   Compiling prettyplease v0.2.37
   Compiling hashbrown v0.15.5
   Compiling rustls-pki-types v1.15.0
   Compiling hybrid-array v0.4.13
   Compiling socket2 v0.6.5
   Compiling mio v1.2.2
   Compiling untrusted v0.9.0
   Compiling crunchy v0.2.4
   Compiling pkg-config v0.3.33
   Compiling crc32fast v1.5.0
   Compiling httparse v1.10.1
   Compiling utf8parse v0.2.2
   Compiling fixedbitset v0.5.7
   Compiling hex v0.4.3
   Compiling async-task v4.7.1
   Compiling anstyle-parse v1.0.0
   Compiling block-buffer v0.12.1
   Compiling crypto-common v0.2.2
   Compiling memoffset v0.6.5
   Compiling bstr v1.13.0
   Compiling const-oid v0.10.2
   Compiling petgraph v0.8.3
   Compiling anstyle v1.0.14
   Compiling rustc-hash v2.1.3
   Compiling simd-adler32 v0.3.10
   Compiling anstyle-query v1.1.5
   Compiling colorchoice v1.0.5
   Compiling adler2 v2.0.1
   Compiling drm-sys v0.8.1
   Compiling zmij v1.0.23
   Compiling same-file v1.0.6
   Compiling is_terminal_polyfill v1.70.2
   Compiling regex v1.13.1
   Compiling portable-atomic v1.14.0
   Compiling cfg_aliases v0.2.2
   Compiling tiny-keccak v2.0.2
   Compiling syn v1.0.109
   Compiling temp-dir v0.1.16
   Compiling multimap v0.10.1
   Compiling atomic-waker v1.1.2
   Compiling rustls v0.23.42
   Compiling digest v0.11.3
   Compiling piper v0.2.5
   Compiling gettext-sys v0.26.0
   Compiling logos-codegen v0.16.1
   Compiling globset v0.4.19
   Compiling nix v0.31.3
   Compiling serde_derive v1.0.229
   Compiling thiserror-impl v2.0.19
   Compiling polling v3.11.0
   Compiling anstream v1.0.0
   Compiling rayon v1.12.0
   Compiling walkdir v2.5.0
   Compiling miniz_oxide v0.8.9
   Compiling enumflags2_derive v0.7.12
   Compiling prost-derive v0.14.4
   Compiling displaydoc v0.2.6
   Compiling miette-derive v7.6.0
   Compiling logos-derive v0.15.1
   Compiling tokio-macros v2.7.1
   Compiling tracing-attributes v0.1.31
   Compiling logos v0.15.1
   Compiling async-signal v0.2.14
   Compiling tinystr v0.8.3
   Compiling bytemuck_derive v1.11.0
   Compiling type-map v0.5.1
   Compiling unic-langid-impl v0.9.6
   Compiling rustls-webpki v0.103.13
   Compiling http v1.4.2
   Compiling unic-langid v0.9.6
   Compiling async-lock v3.4.2
   Compiling filetime v0.2.29
   Compiling logos-derive v0.16.1
   Compiling drm-fourcc v2.2.0
   Compiling tokio v1.53.1
   Compiling futures-sink v0.3.33
   Compiling serde_json v1.0.151
   Compiling vcpkg v0.2.15
   Compiling miette v7.6.0
   Compiling base64 v0.22.1
   Compiling cpufeatures v0.3.0
   Compiling siphasher v1.0.3
   Compiling subtle v2.6.1
   Compiling linux-raw-sys v0.9.4
   Compiling rustix v0.38.44
   Compiling phf_shared v0.14.0
   Compiling prost v0.14.4
   Compiling tracing v0.1.44
   Compiling ureq-proto v0.6.0
   Compiling sha2 v0.11.0
   Compiling libsqlite3-sys v0.38.1
   Compiling async-process v2.5.0
   Compiling futures-channel v0.3.33
   Compiling bytemuck v1.25.2
   Compiling logos v0.16.1
   Compiling intl-memoizer v0.5.3
   Compiling intl_pluralrules v7.0.2
   Compiling fluent-langneg v0.13.1
   Compiling flate2 v1.1.9
   Compiling prost-types v0.14.4
   Compiling ignore v0.4.31
   Compiling fluent-syntax v0.12.0
   Compiling strum_macros v0.28.0
   Compiling async-recursion v1.1.1
   Compiling futures-macro v0.3.33
   Compiling terminal_size v0.4.4
   Compiling async-trait v0.1.91
   Compiling serde_repr v0.1.21
   Compiling blocking v1.6.2
   Compiling async-executor v1.14.0
   Compiling webpki-roots v1.0.9
   Compiling xattr v1.6.1
   Compiling uuid v1.24.0
   Compiling is-terminal v0.4.17
   Compiling protox-parse v0.9.0
   Compiling prost-reflect v0.16.5
   Compiling prost-build v0.14.4
   Compiling zvariant_utils v3.5.0
   Compiling enumflags2 v0.7.12
   Compiling async-broadcast v0.7.2
   Compiling jobserver v0.1.35
   Compiling ordered-stream v0.2.0
   Compiling version_check v0.9.5
   Compiling clap_lex v1.1.0
   Compiling gbm-sys v0.4.0
   Compiling strsim v0.11.1
   Compiling unicode-width v0.2.2
   Compiling shell-escape v0.1.5
   Compiling thiserror v1.0.69
   Compiling utf8-zero v0.8.1
   Compiling bitflags v1.3.2
   Compiling option-ext v0.2.0
   Compiling linux-raw-sys v0.4.15
   Compiling futures-task v0.3.33
   Compiling percent-encoding v2.3.2
   Compiling foldhash v0.2.0
   Compiling zerocopy v0.8.55
   Compiling self_cell v1.3.0
   Compiling zvariant_derive v5.13.1
   Compiling fluent-bundle v0.16.0
   Compiling futures-util v0.3.33
   Compiling dirs-sys v0.4.1
   Compiling clap_builder v4.6.2
   Compiling nix v0.22.3
   Compiling cargo-util v0.2.30
   Compiling ahash v0.8.12
   Compiling uuid v0.8.2
   Compiling colored v1.9.4
   Compiling strum v0.28.0
   Compiling tar v0.4.46
   Compiling const-random-macro v0.1.16
   Compiling drm-ffi v0.9.1
   Compiling sysinfo v0.29.11
   Compiling ureq v3.3.0
   Compiling phf_generator v0.14.0
   Compiling clap_derive v4.6.3
   Compiling thiserror-impl v1.0.69
   Compiling locale_config v0.3.0
   Compiling zvariant v5.13.1
   Compiling cmake v0.1.58
   Compiling protox v0.9.1
   Compiling libloading v0.8.9
   Compiling ash v0.38.0+1.3.281
   Compiling khronos-egl v6.0.0
   Compiling triggered v0.1.3
   Compiling arrayvec v0.7.8
   Compiling uucore v0.9.0
   Compiling magpie-platform-linux v1.2.0 (/build/source/subprojects/magpie/platform-linux)
   Compiling futures-executor v0.3.33
   Compiling drm v0.14.1
   Compiling nng-c-sys v1.11.1
   Compiling gettext-rs v0.7.7
   Compiling vte v0.15.0
   Compiling phf_macros v0.14.0
   Compiling const-random v0.1.18
   Compiling hashlink v0.12.1
   Compiling fluent v0.17.0
   Compiling dirs v5.0.1
   Compiling os_display v0.1.4
   Compiling bitcode_derive v0.6.9
   Compiling clap v4.6.3
   Compiling rustix-openpty v0.2.0
   Compiling uucore_procs v0.9.0
   Compiling bmart-derive v0.1.4
   Compiling ini_core v0.2.0
   Compiling zbus_names v4.3.4
   Compiling magpie-types v1.2.0 (/build/source/subprojects/magpie/types)
   Compiling jiff-core v0.1.0
   Compiling signal-hook v0.4.4
   Compiling fallible-iterator v0.3.0
   Compiling fallible-streaming-iterator v0.1.9
   Compiling xdg v2.5.2
   Compiling bmart v0.2.12
   Compiling phf v0.14.0
   Compiling rusqlite v0.40.1
   Compiling freedesktop-icons v0.4.0
   Compiling gbm v0.18.0
   Compiling virtual-terminal v0.1.5
   Compiling zbus_macros v5.18.0
   Compiling vt100 v0.16.2
   Compiling futures v0.3.33
   Compiling jiff v0.2.34
   Compiling app-rummage v1.2.0 (/build/source/subprojects/magpie/platform-linux/crates/app-rummage)
   Compiling env_filter v2.0.0
   Compiling which v8.0.5
   Compiling bitcode v0.6.9
error: failed to run custom build command for `magpie-platform-linux v1.2.0 (/build/source/subprojects/magpie/platform-linux)`

Caused by:
  process didn't exit successfully: `/build/source/build/subprojects/magpie/src/debug/build/magpie-platform-linux/28ec9203b4718f19/out/build_script_build` (exit status: 1)
  --- stderr
  Error: Io(Custom { kind: Uncategorized, error: "failed to lookup address information: Temporary failure in name resolution" })
warning: build failed, waiting for other jobs to finish...
[50/52] Generating resources/missioncenter_gresource with a custom command
FAILED: [code=101] subprojects/magpie/src/missioncenter-magpie 
/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/sh -c 'env CARGO_HOME=/build/source/build/subprojects/magpie/cargo-home env RUSTFLAGS="" env MC_PATCH_BINARY=/nix/store/r1b90c73ixpn83rkqnvsk39vf3y5biwg-patch-2.8.1/bin/patch /nix/store/iqlnslasiklamy4r7i1wxm187b4z4lms-cargo-1.100.1/bin/cargo build --manifest-path /build/source/subprojects/magpie/Cargo.toml --target-dir /build/source/build/subprojects/magpie/src && cp /build/source/build/subprojects/magpie/src/debug/magpie subprojects/magpie/src/missioncenter-magpie'
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9-xanmod1, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`


### Notify maintainers

@GaetanLepage @getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607214

From: "thibautbenjamin" <thibautbenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cosmic-ext-ctl
Date: Tue, 29 Dec 2026 16:53:46 +0000
Message-ID: <609012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609012
X-GitHub-Login: thibautbenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Rebuild a system that has the cosmic desktop environment installed

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358551306

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/db8mhccwlhbsf99g6gahsplh54vrwwgv-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cosmic-ext-ctl-1.6.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 20 --target x86_64-unknown-linux-gnu --offline --profile release
warning: `package.homepage` is redundant with `package.repository`
 --> Cargo.toml:6:12
  |
6 | homepage = "https://github.com/cosmic-utils/cosmic-ctl"
  |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
7 | repository = "https://github.com/cosmic-utils/cosmic-ctl"
  |              --------------------------------------------
  |
  = note: `cargo::redundant_homepage` is set to `warn` by default
help: consider removing `package.homepage`
warning: `cosmic-ctl` (manifest) generated 1 warning
   Compiling proc-macro2 v1.0.107
   Compiling quote v1.0.47
   Compiling unicode-ident v1.0.27
   Compiling serde_core v1.0.229
   Compiling cfg-if v1.0.5
   Compiling libc v0.2.190
   Compiling log v0.4.34
   Compiling smallvec v1.16.3
   Compiling once_cell v1.21.4
   Compiling rustix v1.1.5
   Compiling linux-raw-sys v0.12.1
   Compiling pin-project-lite v0.2.17
   Compiling version_check v0.9.5
   Compiling libm v0.2.16
   Compiling pkg-config v0.3.34
   Compiling memchr v2.8.3
   Compiling autocfg v1.5.1
   Compiling thiserror v2.0.21
   Compiling serde v1.0.229
   Compiling find-msvc-tools v0.1.14
   Compiling libloading v0.8.9
   Compiling shlex v2.0.1
   Compiling cc v1.8.0
   Compiling dlib v0.5.3
   Compiling scoped-tls v1.0.1
   Compiling downcast-rs v1.2.1
   Compiling wayland-client v0.31.15
   Compiling tracing-core v0.1.36
   Compiling cfg_aliases v0.2.2
   Compiling futures-core v0.3.34
   Compiling thiserror v1.0.69
   Compiling futures-io v0.3.34
   Compiling build_helpers v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling stable_deref_trait v1.2.1
   Compiling uncased v0.9.10
   Compiling slab v0.4.12
   Compiling siphasher v1.0.4
   Compiling smithay-client-toolkit v0.20.0
   Compiling xcursor v0.3.11
   Compiling num-traits v0.2.19
   Compiling cursor-icon v1.2.0
   Compiling xkeysym v0.2.1
   Compiling wayland-sys v0.31.11
   Compiling rustc-hash v2.1.3
   Compiling raw-window-handle v0.6.2
   Compiling fastrand v2.5.0
   Compiling quick-xml v0.41.0
   Compiling arrayvec v0.7.8
   Compiling phf_shared v0.13.1
   Compiling as-raw-xcb-connection v1.0.1
   Compiling simd-adler32 v0.3.10
   Compiling x11rb-protocol v0.13.2
   Compiling parking v2.2.1
   Compiling futures-sink v0.3.34
   Compiling phf_generator v0.13.1
   Compiling adler2 v2.0.1
   Compiling crc32fast v1.5.2
   Compiling syn v3.0.9
   Compiling syn v2.0.119
   Compiling unicode-segmentation v1.13.3
   Compiling futures-channel v0.3.34
   Compiling winnow v1.0.4
   Compiling by_address v1.2.1
   Compiling futures-task v0.3.34
   Compiling miniz_oxide v0.9.1
   Compiling iced_core v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling slotmap v1.1.1
   Compiling smol_str v0.3.6
   Compiling palette_math v0.7.7
   Compiling crossbeam-utils v0.8.23
   Compiling web-time v1.1.0
   Compiling equivalent v1.0.3
   Compiling hashbrown v0.17.1
   Compiling lilt v0.8.2
   Compiling glam v0.25.0
   Compiling typenum v1.20.1
   Compiling core_maths v0.1.1
   Compiling wayland-scanner v0.31.11
   Compiling memmap2 v0.9.11
   Compiling flate2 v1.1.10
   Compiling rustix v0.38.44
   Compiling bytes v1.12.1
   Compiling toml_datetime v1.1.2+spec-1.1.0
   Compiling ttf-parser v0.25.1
   Compiling errno v0.3.14
   Compiling miniz_oxide v0.8.9
   Compiling wayland-backend v0.3.17
   Compiling indexmap v2.14.2
   Compiling toml_parser v1.1.5+spec-1.1.0
   Compiling fdeflate v0.3.7
   Compiling roxmltree v0.20.0
   Compiling approx v0.5.1
   Compiling linux-raw-sys v0.4.15
   Compiling parking_lot_core v0.9.12
   Compiling concurrent-queue v2.5.0
   Compiling hybrid-array v0.4.15
   Compiling signal-hook-registry v1.4.8
   Compiling event-listener v5.4.2
   Compiling unicode-script v0.5.8
   Compiling toml_edit v0.25.17+spec-1.1.0
   Compiling tinyvec v1.13.3
   Compiling bitflags v2.13.2
   Compiling fontconfig-parser v0.5.8
   Compiling self_cell v1.3.0
   Compiling event-listener-strategy v0.5.4
   Compiling crypto-common v0.2.2
   Compiling block-buffer v0.12.1
   Compiling futures-lite v2.6.1
   Compiling unicase v2.10.0
   Compiling drm-sys v0.6.1
   Compiling float-cmp v0.9.0
   Compiling byteorder-lite v0.1.0
   Compiling const-oid v0.10.2
   Compiling zerocopy v0.8.63
   Compiling bitflags v1.3.2
   Compiling unicode-bidi v0.3.18
   Compiling strict-num v0.1.1
   Compiling mime_guess v2.0.5
   Compiling euclid v0.22.14
   Compiling async-io v2.6.0
   Compiling zune-core v0.5.3
   Compiling zeno v0.3.3
   Compiling proc-macro-crate v3.5.0
   Compiling cpufeatures v0.3.1
   Compiling digest v0.11.3
   Compiling linux-raw-sys v0.6.5
   Compiling same-file v1.0.6
   Compiling yazi v0.2.1
   Compiling arrayref v0.3.9
   Compiling drm-fourcc v2.2.0
   Compiling pxfm v0.1.30
   Compiling sys-locale v0.3.2
   Compiling walkdir v2.5.0
   Compiling sha2 v0.11.1
   Compiling zune-jpeg v0.5.15
   Compiling png v0.18.1
   Compiling lyon_geom v1.0.19
   Compiling fontdb v0.23.0
   Compiling kurbo v0.11.3
   Compiling tiny-xlib v0.2.5
   Compiling mutate_once v0.1.2
   Compiling unicode-linebreak v0.1.5
   Compiling writeable v0.6.4
   Compiling mime v0.3.17
   Compiling endi v1.1.1
   Compiling unicode-properties v0.1.4
   Compiling base64 v0.22.1
   Compiling linebender_resource_handle v0.1.1
   Compiling rangemap v1.8.0
   Compiling unicode-bidi-mirroring v0.4.0
   Compiling unicode-ccc v0.4.0
   Compiling litemap v0.8.3
   Compiling synstructure v0.14.0
   Compiling rustversion v1.0.23
   Compiling async-task v4.7.1
   Compiling svgtypes v0.15.3
   Compiling kamadak-exif v0.6.1
   Compiling drm-ffi v0.7.1
   Compiling rust-embed-utils v8.13.0
   Compiling lyon_path v1.0.19
   Compiling png v0.17.16
   Compiling async-channel v2.5.0
   Compiling softbuffer v0.4.1 (https://github.com/pop-os/softbuffer?tag=cosmic-4.0#c2b2c19d)
   Compiling proc-macro2-diagnostics v0.10.1
   Compiling simplecss v0.2.2
   Compiling data-url v0.3.2
   Compiling zune-core v0.4.12
   Compiling tracing-attributes v0.1.31
   Compiling thiserror-impl v1.0.69
   Compiling phf_macros v0.13.1
   Compiling palette_derive v0.7.7
   Compiling enumflags2_derive v0.7.12
   Compiling zerocopy-derive v0.8.63
   Compiling moxcms v0.8.1
   Compiling color_quant v1.1.0
   Compiling phf v0.13.1
   Compiling weezl v0.1.12
   Compiling atomic-waker v1.1.2
   Compiling serde_derive v1.0.229
   Compiling thiserror-impl v2.0.21
   Compiling displaydoc v0.2.7
   Compiling bytemuck_derive v1.12.1
   Compiling zerofrom-derive v0.1.8
   Compiling yoke-derive v0.8.4
   Compiling zerovec-derive v0.11.6
   Compiling tracing v0.1.44
   Compiling futures-macro v0.3.34
   Compiling tinystr v0.8.4
   Compiling utf8_iter v1.0.4
   Compiling quick-error v2.0.1
   Compiling unicode-vo v0.1.0
   Compiling icu_normalizer_data v2.3.0
   Compiling ctor v0.10.1
   Compiling getrandom v0.4.3
   Compiling inotify-sys v0.1.8
   Compiling xmlwriter v0.1.0
   Compiling icu_properties_data v2.3.0
   Compiling imagesize v0.13.0
   Compiling pico-args v0.5.0
   Compiling type-map v0.5.1
   Compiling polling v3.11.0
   Compiling zerofrom v0.1.8
   Compiling gethostname v1.1.0
   Compiling bytemuck v1.25.2
   Compiling yoke v0.8.3
   Compiling x11rb v0.13.2
   Compiling image-webp v0.2.4
   Compiling futures-util v0.3.34
   Compiling gif v0.13.3
   Compiling calloop v0.14.5
   Compiling zerovec v0.11.8
   Compiling zerotrie v0.2.5
   Compiling font-types v0.12.6
   Compiling font-types v0.11.3
   Compiling tiny-skia-path v0.11.4
   Compiling read-fonts v0.41.0
   Compiling read-fonts v0.37.0
   Compiling rustybuzz v0.20.1
   Compiling wayland-csd-frame v0.3.0
   Compiling clipboard_x11 v0.4.2 (https://github.com/pop-os/window_clipboard.git?tag=sctk-0.20#f68595ee)
   Compiling unic-langid-impl v0.9.6
   Compiling icu_locale_core v2.3.0
   Compiling unic-langid v0.9.6
   Compiling potential_utf v0.1.6
   Compiling zvariant_utils v4.2.0
   Compiling palette v0.7.7
   Compiling enumflags2 v0.7.12
   Compiling wayland-protocols v0.32.13
   Compiling wayland-cursor v0.31.14
   Compiling calloop-wayland-source v0.4.1
   Compiling zcheapstr v1.1.0
   Compiling image v0.25.10
   Compiling zvariant_derive v5.15.0
   Compiling usvg v0.45.1
   Compiling icu_provider v2.3.1
   Compiling zvariant v5.15.0
   Compiling futures-executor v0.3.34
   Compiling futures v0.3.34
   Compiling icu_collections v2.3.0
   Compiling toml v0.5.11
   Compiling basic-toml v0.1.10
   Compiling half v2.7.1
   Compiling async-signal v0.2.14
   Compiling tiny-skia v0.11.4
   Compiling drm v0.11.1
   Compiling rgb v0.8.53
   Compiling piper v0.2.5
   Compiling zune-jpeg v0.4.21
   Compiling rust-embed-impl v8.13.0
   Compiling zbus_names v4.3.4
   Compiling async-lock v3.4.2
   Compiling iced_runtime v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling scopeguard v1.2.0
   Compiling yansi v1.0.1
   Compiling typeid v1.0.3
   Compiling strsim v0.11.1
   Compiling i18n-config v0.4.8
   Compiling async-process v2.5.0
   Compiling lock_api v0.4.14
   Compiling zbus_macros v5.19.0
   Compiling resvg v0.45.1
   Compiling blocking v1.7.0
   Compiling find-crate v0.6.3
   Compiling fluent-langneg v0.13.1
   Compiling intl_pluralrules v7.0.2
   Compiling intl-memoizer v0.5.3
   Compiling fluent-syntax v0.12.0
   Compiling serde_repr v0.1.21
   Compiling async-recursion v1.2.0
   Compiling async-trait v0.1.92
   Compiling async-executor v1.14.0
   Compiling skrifa v0.40.0
   Compiling harfrust v0.5.2
   Compiling async-broadcast v0.7.2
   Compiling uuid v1.28.0
   Compiling kurbo v0.10.4
   Compiling skrifa v0.44.0
   Compiling ordered-stream v0.2.0
   Compiling ident_case v1.0.1
   Compiling hex v0.4.3
   Compiling zmij v1.0.23
   Compiling wayland-protocols-wlr v0.3.12
   Compiling wayland-protocols-experimental v20250721.0.1
   Compiling wayland-protocols-misc v0.3.12
   Compiling swash v0.2.10
   Compiling signal-hook v0.3.18
   Compiling option-ext v0.2.0
   Compiling heck v0.4.1
   Compiling fnv v1.0.7
   Compiling darling_core v0.21.3
   Compiling ouroboros_macro v0.18.5
   Compiling dirs-sys v0.5.0
   Compiling smithay-clipboard v0.8.0 (https://github.com/pop-os/smithay-clipboard?tag=sctk-0.20#859b02c8)
   Compiling fluent-bundle v0.16.0
   Compiling mime v0.1.0 (https://github.com/pop-os/window_clipboard.git?tag=sctk-0.20#f68595ee)
   Compiling dnd v0.1.0 (https://github.com/pop-os/window_clipboard.git?tag=sctk-0.20#f68595ee)
   Compiling clipboard_wayland v0.2.2 (https://github.com/pop-os/window_clipboard.git?tag=sctk-0.20#f68595ee)
   Compiling zbus v5.19.0
   Compiling window_clipboard v0.4.1 (https://github.com/pop-os/window_clipboard.git?tag=sctk-0.20#f68595ee)
   Compiling icu_properties v2.3.0
   Compiling inotify v0.11.5
   Compiling tempfile v3.27.0
   Compiling icu_normalizer v2.3.0
   Compiling i18n-embed-impl v0.8.4
   Compiling cosmic-text v0.19.0
   Compiling parking_lot v0.12.5
   Compiling notify-types v2.1.0
   Compiling mio v1.2.4
   Compiling iced_widget v0.14.2 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling itoa v1.0.18
   Compiling aliasable v0.1.3
   Compiling serde_json v1.0.154
   Compiling utf8parse v0.2.2
   Compiling xdg v3.0.0
   Compiling static_assertions v1.1.0
   Compiling ouroboros v0.18.5
   Compiling anstyle-parse v1.0.0
   Compiling notify v8.2.0
   Compiling idna_adapter v1.2.2
   Compiling ron v0.12.2
   Compiling darling_macro v0.21.3
   Compiling iced_futures v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling atomicwrites v0.4.2 (https://github.com/jackpot51/rust-atomicwrites#043ab485)
   Compiling iced_graphics v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling iced_debug v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling iced_tiny_skia v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling fluent v0.17.0
   Compiling dirs v6.0.0
   Compiling rust-embed v8.13.0
   Compiling arc-swap v1.9.2
   Compiling iced_renderer v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling cosmic-config-derive v1.0.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling mio v0.8.11
   Compiling proc-macro-error-attr3 v3.1.1
   Compiling iced v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling anstyle v1.0.14
   Compiling anstyle-query v1.1.5
   Compiling colorchoice v1.0.5
   Compiling foldhash v0.2.0
   Compiling regex-automata v0.4.18
   Compiling percent-encoding v2.3.2
   Compiling is_terminal_polyfill v1.70.2
   Compiling anstream v1.0.0
   Compiling form_urlencoded v1.2.2
   Compiling proc-macro-error3 v3.1.1
   Compiling signal-hook-mio v0.2.5
   Compiling bstr v1.13.1
   Compiling i18n-embed v0.16.0
   Compiling iced_program v0.14.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling cosmic-settings-daemon v0.1.0 (https://github.com/pop-os/dbus-settings-bindings#eed01dd3)
   Compiling darling v0.21.3
   Compiling idna v1.1.0
   Compiling serde_spanned v0.6.9
   Compiling csscolorparser v0.8.4
   Compiling toml_datetime v0.6.11
   Compiling hex_color v3.0.0
   Compiling cosmic-config v1.0.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling derive_utils v0.16.0
   Compiling btoi v0.5.0
   Compiling libcosmic v1.0.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling thread_local v1.1.10
   Compiling almost v0.2.0
   Compiling toml_write v0.1.2
   Compiling jiff-core v0.1.1
   Compiling configparser v3.3.0
   Compiling clap_lex v1.1.1
   Compiling heck v0.5.0
   Compiling byteorder v1.5.0
   Compiling grid v1.0.1
   Compiling winnow v0.7.15
   Compiling taffy v0.9.2
   Compiling jiff v0.2.38
   Compiling fxhash v0.2.1
   Compiling clap_builder v4.6.7
   Compiling clap_derive v4.6.7
   Compiling cosmic-theme v1.0.0 (https://github.com/pop-os/libcosmic.git#e1f2cd2e)
   Compiling fuzzy-matcher v0.3.7
   Compiling cosmic-freedesktop-icons v0.4.0 (https://github.com/pop-os/freedesktop-icons#ab4c57b8)
   Compiling auto_enums v0.8.10
   Compiling url v2.5.8
   Compiling toml_edit v0.22.27
   Compiling i18n-embed-fl v0.10.1
   Compiling derive_setters v0.1.9
   Compiling crossterm v0.25.0
   Compiling float-cmp v0.10.0
   Compiling newline-converter v0.3.0
   Compiling unsafe-libyaml v0.2.11
   Compiling unicode-width v0.1.14
   Compiling ryu v1.0.23
   Compiling apply v0.3.0
   Compiling dyn-clone v1.0.20
   Compiling home v0.5.12
   Compiling css-color v0.2.8
   Compiling serde_yaml v0.9.34+deprecated
   Compiling etcetera v0.8.0
   Compiling inquire v0.7.5
   Compiling clap v4.6.7
   Compiling ron v0.10.1
   Compiling unescaper v0.1.10
   Compiling glob v0.3.4
   Compiling bracoxide v0.1.8
   Compiling toml v0.8.23
   Compiling cosmic-ctl v1.6.0 (/build/source)
warning: unused dependency `serde_yaml`
  --> Cargo.toml:25:1
   |
25 | serde_yaml = "0.9.34"
   | ^^^^^^^^^^^^^^^^^^^^^
   |
   = note: `cargo::unused_dependencies` is set to `warn` by default
help: consider removing the dependency on `serde_yaml`
warning: `cosmic-ctl` (manifest) generated 1 warning
    Finished `release` profile [optimized] target(s) in 1m 32s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 1 minutes 33 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 20 --profile release --target x86_64-unknown-linux-gnu --offline --
warning: `package.homepage` is redundant with `package.repository`
 --> Cargo.toml:6:12
  |
6 | homepage = "https://github.com/cosmic-utils/cosmic-ctl"
  |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
7 | repository = "https://github.com/cosmic-utils/cosmic-ctl"
  |              --------------------------------------------
  |
  = note: `cargo::redundant_homepage` is set to `warn` by default
help: consider removing `package.homepage`
warning: `cosmic-ctl` (manifest) generated 1 warning
   Compiling predicates-core v1.0.10
   Compiling difflib v0.4.0
   Compiling assert_cmd v2.2.2
   Compiling termtree v0.5.1
   Compiling wait-timeout v0.2.1
   Compiling predicates-tree v1.0.13
   Compiling predicates v3.1.4
   Compiling cosmic-ctl v1.6.0 (/build/source)
warning: unused dependency `serde_yaml`
  --> Cargo.toml:25:1
   |
25 | serde_yaml = "0.9.34"
   | ^^^^^^^^^^^^^^^^^^^^^
   |
   = note: `cargo::unused_dependencies` is set to `warn` by default
help: consider removing the dependency on `serde_yaml`
warning: `cosmic-ctl` (manifest) generated 1 warning
    Finished `release` profile [optimized] target(s) in 3.62s
     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/build/cosmic-ctl/1262e5802a588ea8/out/cosmic_ctl-1262e5802a588ea8)

running 21 tests
test tests::cli::test_backup_command ... FAILED
test tests::cli::test_apply_command_verbose ... FAILED
test tests::cli::test_delete_command ... FAILED
test tests::cli::test_read_command ... FAILED
test tests::cli::test_apply_command_toml ... FAILED
test tests::cli::test_backup_command_ron ... FAILED
test tests::cli::test_reset_command ... FAILED
test tests::cli::test_apply_command_ron ... FAILED
test tests::cli::test_apply_command ... FAILED
test tests::cli::test_backup_command_verbose ... FAILED
test tests::cli::test_backup_command_toml ... FAILED
test tests::cli::test_reset_command_with_exclude ... FAILED
test tests::cli::test_reset_command_empty_config ... FAILED
test tests::cli::test_reset_command_with_exclude_brace_expansion ... FAILED
test tests::cli::test_reset_command_verbose ... FAILED
test tests::cli::test_reset_command_with_exclude_component_version ... FAILED
test tests::cli::test_reset_command_with_exclude_with_brace_expansion_and_wildcard ... FAILED
test tests::cli::test_reset_command_with_exclude_with_wildcard ... FAILED
test tests::cli::test_backup_command_with_explicit_format ... FAILED
test tests::cli::test_write_command ... FAILED
test tests::cli::test_reset_command_with_exclude_entire_component ... FAILED

failures:

---- tests::cli::test_backup_command stdout ----

thread 'tests::cli::test_backup_command' (7478) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- tests::cli::test_apply_command_verbose stdout ----

thread 'tests::cli::test_apply_command_verbose' (7477) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_delete_command stdout ----

thread 'tests::cli::test_delete_command' (7483) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_read_command stdout ----

thread 'tests::cli::test_read_command' (7484) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_apply_command_toml stdout ----

thread 'tests::cli::test_apply_command_toml' (7476) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_backup_command_ron stdout ----

thread 'tests::cli::test_backup_command_ron' (7479) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_reset_command stdout ----

thread 'tests::cli::test_reset_command' (7485) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_apply_command_ron stdout ----

thread 'tests::cli::test_apply_command_ron' (7475) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_apply_command stdout ----

thread 'tests::cli::test_apply_command' (7474) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_backup_command_verbose stdout ----

thread 'tests::cli::test_backup_command_verbose' (7481) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_backup_command_toml stdout ----

thread 'tests::cli::test_backup_command_toml' (7480) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_reset_command_with_exclude stdout ----

thread 'tests::cli::test_reset_command_with_exclude' (7488) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_reset_command_empty_config stdout ----

thread 'tests::cli::test_reset_command_empty_config' (7486) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_reset_command_with_exclude_brace_expansion stdout ----

thread 'tests::cli::test_reset_command_with_exclude_brace_expansion' (7489) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_reset_command_verbose stdout ----

thread 'tests::cli::test_reset_command_verbose' (7487) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_reset_command_with_exclude_component_version stdout ----

thread 'tests::cli::test_reset_command_with_exclude_component_version' (7490) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_reset_command_with_exclude_with_brace_expansion_and_wildcard stdout ----

thread 'tests::cli::test_reset_command_with_exclude_with_brace_expansion_and_wildcard' (7492) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_reset_command_with_exclude_with_wildcard stdout ----

thread 'tests::cli::test_reset_command_with_exclude_with_wildcard' (7493) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_backup_command_with_explicit_format stdout ----

thread 'tests::cli::test_backup_command_with_explicit_format' (7482) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_write_command stdout ----

thread 'tests::cli::test_write_command' (7494) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`

---- tests::cli::test_reset_command_with_exclude_entire_component stdout ----

thread 'tests::cli::test_reset_command_with_exclude_entire_component' (7491) panicked at /build/cosmic-ext-ctl-1.6.0-vendor/source-registry-0/assert_cmd-2.2.2/src/cargo.rs:232:5:
`CARGO_BIN_EXE_cosmic-ctl` is unset
help: if this is running within a unit test, move it to an integration test to gain access to `CARGO_BIN_EXE_cosmic-ctl`


failures:
    tests::cli::test_apply_command
    tests::cli::test_apply_command_ron
    tests::cli::test_apply_command_toml
    tests::cli::test_apply_command_verbose
    tests::cli::test_backup_command
    tests::cli::test_backup_command_ron
    tests::cli::test_backup_command_toml
    tests::cli::test_backup_command_verbose
    tests::cli::test_backup_command_with_explicit_format
    tests::cli::test_delete_command
    tests::cli::test_read_command
    tests::cli::test_reset_command
    tests::cli::test_reset_command_empty_config
    tests::cli::test_reset_command_verbose
    tests::cli::test_reset_command_with_exclude
    tests::cli::test_reset_command_with_exclude_brace_expansion
    tests::cli::test_reset_command_with_exclude_component_version
    tests::cli::test_reset_command_with_exclude_entire_component
    tests::cli::test_reset_command_with_exclude_with_brace_expansion_and_wildcard
    tests::cli::test_reset_command_with_exclude_with_wildcard
    tests::cli::test_write_command

test result: FAILED. 0 passed; 21 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cosmic-ctl`
```

### Additional context

The package has not been updated recently, but was building before. I suspect that the breakage is caused by an update of other packages related to the cosmic desktop environment

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@HeitorAugustoLN 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/609012

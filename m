From: "argxentakato" <argxentakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: packet
Date: Thu, 31 Dec 2026 09:16:48 +0000
Message-ID: <609753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609753
X-GitHub-Login: argxentakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Build `pkgs.packet` (`0.5.3`) on `x86_64-linux`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358706541

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/z8w1d4sp3n0lxlcym2hdzcbg3a62dpn3-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/packet-0.5.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3 --libdir=/nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/lib --libexecdir=/nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/libexec --bindir=/nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/bin --sbindir=/nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/sbin --includedir=/nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/include --mandir=/nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/share/man --infodir=/nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/share/info --localedir=/nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
The Meson build system
Version: 1.12.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: packet
Project version: 0.5.3
Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.100.1 "1.100.1")
Rust linker for the host machine:  ld.bfd 2.46.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/9q4yhs04ai1nvsndx8mhx3w0izg3v05p-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.90.1
Run-time dependency gio-2.0 found: YES 2.90.1
Run-time dependency gtk4 found: YES 4.24.1
Program glib-compile-resources found: YES (/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-resources)
Program glib-compile-schemas found: YES (/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-schemas)
Program desktop-file-validate found: YES (/nix/store/w2x463p9cv8ha78cpmrhy3ig97li26fy-desktop-file-utils-0.28/bin/desktop-file-validate)
Program appstreamcli found: YES (/nix/store/00ssyp7i0swzdl3hvahrlwsb7n0g44w0-appstream-1.2.3/bin/appstreamcli)
Program cargo found: YES (/nix/store/iqlnslasiklamy4r7i1wxm187b4z4lms-cargo-1.100.1/bin/cargo)
Program blueprint-compiler found: YES (/nix/store/7jv3vcgj952xjlqwkckq4ypan2pv6xil-blueprint-compiler-0.22.2/bin/blueprint-compiler)
Found pkg-config: YES (/nix/store/9q4yhs04ai1nvsndx8mhx3w0izg3v05p-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Dependency gio-2.0 for host machine found: YES 2.90.1 (cached)
Program /nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-resources found: YES (/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-resources)
Configuring packet_nautilus.py using configuration
Configuring io.github.nozwock.Packet.desktop.in using configuration
Program msgfmt found: YES (/nix/store/ggw33wm4hvymg7ixd0h6y88w0rjvypaz-gettext-1.0/bin/msgfmt)
Configuring io.github.nozwock.Packet.metainfo.xml.in using configuration
Configuring io.github.nozwock.Packet.releases.xml.in using configuration
Configuring io.github.nozwock.Packet.gschema.xml using configuration
Configuring io.github.nozwock.Packet.service using configuration
Program msginit found: YES (/nix/store/ggw33wm4hvymg7ixd0h6y88w0rjvypaz-gettext-1.0/bin/msginit)
Program msgmerge found: YES (/nix/store/ggw33wm4hvymg7ixd0h6y88w0rjvypaz-gettext-1.0/bin/msgmerge)
Program xgettext found: YES (/nix/store/ggw33wm4hvymg7ixd0h6y88w0rjvypaz-gettext-1.0/bin/xgettext)
Configuring config.rs using configuration
Message: Building in release mode
Dependency gio-2.0 for host machine found: YES 2.90.1 (cached)
Program /nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-schemas found: YES (/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/bin/glib-compile-schemas)
Program gtk4-update-icon-cache found: YES (/nix/store/ia8cpi2kjaywlmp8r7sfjcryzhdrcwxb-gtk4-4.24.1/bin/gtk4-update-icon-cache)
Program update-desktop-database found: YES (/nix/store/w2x463p9cv8ha78cpmrhy3ig97li26fy-desktop-file-utils-0.28/bin/update-desktop-database)
Build targets in project: 36

packet 0.5.3

  User defined options
    auto_features: enabled
    bindir       : /nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/bin
    buildtype    : plain
    includedir   : /nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/include
    infodir      : /nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/share/info
    libdir       : /nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/lib
    libexecdir   : /nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/libexec
    localedir    : /nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/share/locale
    mandir       : /nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/share/man
    prefix       : /nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3
    sbindir      : /nix/store/h8xpqfwc8i2pgc1nbvji7dkvs35wc1gz-packet-0.5.3/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/13dpfmrvdszfrfkb0piiqwngf66wgba3-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j2
[1/33] Merging translations for data/io.github.nozwock.Packet.desktop
[2/33] Merging translations for data/io.github.nozwock.Packet.metainfo.xml
[3/33] Merging translations for data/io.github.nozwock.Packet.releases.xml
[4/33] Building translation po/nl/LC_MESSAGES/packet-nl.mo
[5/33] Building translation po/de/LC_MESSAGES/packet-de.mo
[6/33] Building translation po/et/LC_MESSAGES/packet-et.mo
[7/33] Building translation po/pt_BR/LC_MESSAGES/packet-pt_BR.mo
[8/33] Building translation po/it/LC_MESSAGES/packet-it.mo
[9/33] Building translation po/tr/LC_MESSAGES/packet-tr.mo
[10/33] Building translation po/ko/LC_MESSAGES/packet-ko.mo
[11/33] Building translation po/es_ES/LC_MESSAGES/packet-es_ES.mo
[12/33] Building translation po/fr/LC_MESSAGES/packet-fr.mo
[13/33] Building translation po/fa_IR/LC_MESSAGES/packet-fa_IR.mo
[14/33] Building translation po/ca/LC_MESSAGES/packet-ca.mo
[15/33] Building translation po/pl/LC_MESSAGES/packet-pl.mo
[16/33] Building translation po/ru/LC_MESSAGES/packet-ru.mo
[17/33] Building translation po/cs/LC_MESSAGES/packet-cs.mo
[18/33] Building translation po/oc/LC_MESSAGES/packet-oc.mo
[19/33] Building translation po/az/LC_MESSAGES/packet-az.mo
[20/33] Building translation po/ar/LC_MESSAGES/packet-ar.mo
[21/33] Building translation po/bn/LC_MESSAGES/packet-bn.mo
[22/33] Building translation po/ro/LC_MESSAGES/packet-ro.mo
[23/33] Building translation po/he/LC_MESSAGES/packet-he.mo
[24/33] Building translation po/da/LC_MESSAGES/packet-da.mo
[25/33] Building translation po/uk/LC_MESSAGES/packet-uk.mo
[26/33] Building translation po/pt/LC_MESSAGES/packet-pt.mo
[27/33] Building translation po/kab/LC_MESSAGES/packet-kab.mo
[28/33] Building translation po/zh_Hans/LC_MESSAGES/packet-zh_Hans.mo
[29/33] Building translation po/id/LC_MESSAGES/packet-id.mo
[30/33] Building translation po/fi/LC_MESSAGES/packet-fi.mo
[31/33] Generating data/resources/blueprints with a custom command
warning: Gtk.ShortcutsWindow is deprecated
at ../data/resources/ui/shortcuts.blp line 3 column 1:
   3 |ShortcutsWindow help_overlay {
     |^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsSection is deprecated
at ../data/resources/ui/shortcuts.blp line 6 column 5:
   6 |    ShortcutsSection {
     |    ^^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsGroup is deprecated
at ../data/resources/ui/shortcuts.blp line 10 column 9:
  10 |        ShortcutsGroup {
     |        ^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsShortcut is deprecated
at ../data/resources/ui/shortcuts.blp line 13 column 13:
  13 |            ShortcutsShortcut {
     |            ^^^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsShortcut is deprecated
at ../data/resources/ui/shortcuts.blp line 18 column 13:
  18 |            ShortcutsShortcut {
     |            ^^^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsShortcut is deprecated
at ../data/resources/ui/shortcuts.blp line 23 column 13:
  23 |            ShortcutsShortcut {
     |            ^^^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsShortcut is deprecated
at ../data/resources/ui/shortcuts.blp line 28 column 13:
  28 |            ShortcutsShortcut {
     |            ^^^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

[32/33] Generating data/resources/resources_gresource with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[32/33] Generating src/cargo-build with a custom command
   Compiling proc-macro2 v1.0.95
   Compiling unicode-ident v1.0.18
   Compiling serde v1.0.219
   Compiling libc v0.2.172
   Compiling quote v1.0.40
   Compiling syn v2.0.101
   Compiling equivalent v1.0.2
   Compiling hashbrown v0.15.3
   Compiling indexmap v2.9.0
   Compiling winnow v0.7.10
   Compiling pkg-config v0.3.32
   Compiling heck v0.5.0
   Compiling autocfg v1.4.0
   Compiling target-lexicon v0.12.16
   Compiling smallvec v1.15.0
   Compiling cfg-expr v0.17.2
   Compiling serde_derive v1.0.219
   Compiling version-compare v0.2.0
   Compiling pin-project-lite v0.2.16
   Compiling futures-core v0.3.31
   Compiling futures-io v0.3.31
   Compiling cfg-if v1.0.0
   Compiling slab v0.4.9
   Compiling memchr v2.7.4
   Compiling futures-sink v0.3.31
   Compiling futures-channel v0.3.31
   Compiling futures-macro v0.3.31
   Compiling bitflags v2.9.0
   Compiling pin-utils v0.1.0
   Compiling futures-task v0.3.31
   Compiling futures-util v0.3.31
   Compiling toml_datetime v0.6.9
   Compiling serde_spanned v0.6.8
   Compiling toml_edit v0.22.26
   Compiling synstructure v0.13.2
   Compiling crossbeam-utils v0.8.21
   Compiling toml v0.8.22
   Compiling system-deps v7.0.3
   Compiling proc-macro-crate v3.3.0
   Compiling zeroize v1.8.1
   Compiling zerofrom-derive v0.1.6
   Compiling glib-sys v0.20.9
   Compiling gobject-sys v0.20.9
   Compiling gio-sys v0.20.9
   Compiling futures-executor v0.3.31
   Compiling typenum v1.18.0
   Compiling version_check v0.9.5
   Compiling generic-array v0.14.7
   Compiling zerofrom v0.1.6
   Compiling yoke-derive v0.8.0
   Compiling stable_deref_trait v1.2.0
   Compiling yoke v0.8.0
   Compiling displaydoc v0.2.5
   Compiling once_cell v1.21.3
   Compiling cairo-sys-rs v0.20.7
   Compiling gdk-pixbuf-sys v0.20.7
   Compiling pango-sys v0.20.9
   Compiling zerovec-derive v0.11.1
   Compiling parking v2.2.1
   Compiling const-oid v0.9.6
   Compiling subtle v2.6.1
   Compiling zerovec v0.11.2
   Compiling concurrent-queue v2.5.0
   Compiling gdk4-sys v0.9.6
   Compiling glib-macros v0.20.7
   Compiling event-listener v5.4.0
   Compiling tracing-core v0.1.33
   Compiling signal-hook-registry v1.4.5
   Compiling anyhow v1.0.98
   Compiling event-listener-strategy v0.5.4
   Compiling tinystr v0.8.1
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling tracing-attributes v0.1.28
   Compiling getrandom v0.3.3
   Compiling glib v0.20.9
   Compiling fastrand v2.3.0
   Compiling gio v0.20.9
   Compiling writeable v0.6.1
   Compiling litemap v0.8.0
   Compiling icu_locale_core v2.0.0
   Compiling tracing v0.1.41
   Compiling digest v0.10.7
   Compiling potential_utf v0.1.2
   Compiling zerotrie v0.2.2
   Compiling graphene-sys v0.20.7
   Compiling getrandom v0.2.16
   Compiling libdbus-sys v0.2.5
   Compiling base64ct v1.7.3
   Compiling cfg_aliases v0.2.1
   Compiling icu_properties_data v2.0.1
   Compiling log v0.4.27
   Compiling icu_normalizer_data v2.0.0
   Compiling pem-rfc7468 v0.7.0
   Compiling rand_core v0.6.4
   Compiling icu_provider v2.0.0
   Compiling icu_collections v2.0.0
   Compiling futures-lite v2.6.0
   Compiling enumflags2_derive v0.7.11
   Compiling bytes v1.10.1
   Compiling rustix v1.0.7
   Compiling semver v1.0.26
   Compiling static_assertions v1.1.0
   Compiling either v1.15.0
   Compiling itertools v0.14.0
   Compiling zvariant_utils v3.2.0
   Compiling der v0.7.10
   Compiling gsk4-sys v0.9.6
   Compiling tokio-macros v2.5.0
   Compiling lock_api v0.4.12
   Compiling memoffset v0.9.1
   Compiling socket2 v0.5.9
   Compiling mio v1.0.3
   Compiling linux-raw-sys v0.9.4
   Compiling lazy_static v1.5.0
   Compiling gdk-pixbuf v0.20.9
   Compiling pango v0.20.9
   Compiling tokio v1.45.0
   Compiling icu_normalizer v2.0.0
   Compiling icu_properties v2.0.1
   Compiling spki v0.7.3
   Compiling dbus v0.9.7
   Compiling prost-derive v0.13.5
   Compiling zvariant_derive v5.5.3
   Compiling cairo-rs v0.20.7
   Compiling hmac v0.12.1
   Compiling async-lock v3.4.0
   Compiling gtk4-sys v0.9.6
   Compiling aho-corasick v1.1.3
   Compiling scopeguard v1.2.0
   Compiling async-task v4.7.1
   Compiling thiserror v1.0.69
   Compiling fnv v1.0.7
   Compiling strsim v0.11.1
   Compiling regex-syntax v0.8.5
   Compiling ident_case v1.0.1
   Compiling zerocopy v0.8.25
   Compiling darling_core v0.20.11
   Compiling regex-automata v0.4.9
   Compiling gdk4 v0.9.6
   Compiling rustc_version v0.4.1
   Compiling pkcs8 v0.10.2
   Compiling idna_adapter v1.2.1
   Compiling polling v3.8.0
   Compiling ff v0.13.1
   Compiling async-channel v2.3.1
   Compiling thiserror-impl v1.0.69
   Compiling num-traits v0.2.19
   Compiling utf8_iter v1.0.4
   Compiling percent-encoding v2.3.1
   Compiling serde_json v1.0.140
   Compiling base16ct v0.2.0
   Compiling rustversion v1.0.20
   Compiling atomic-waker v1.1.2
   Compiling prettyplease v0.2.32
   Compiling piper v0.2.4
   Compiling sec1 v0.7.3
   Compiling prost v0.13.5
   Compiling form_urlencoded v1.2.1
   Compiling idna v1.0.3
   Compiling group v0.13.0
   Compiling async-io v2.4.1
   Compiling field-offset v0.3.6
   Compiling regex v1.11.1
   Compiling darling_macro v0.20.11
   Compiling hkdf v0.12.4
   Compiling enumflags2 v0.7.11
   Compiling crypto-bigint v0.5.5
   Compiling endi v1.1.0
   Compiling ryu v1.0.20
   Compiling shlex v1.3.0
   Compiling thiserror v2.0.12
   Compiling regex-syntax v0.6.29
   Compiling parking_lot_core v0.9.10
   Compiling fixedbitset v0.5.7
   Compiling itoa v1.0.15
   Compiling regex-automata v0.1.10
   Compiling petgraph v0.7.1
   Compiling tempfile v3.19.1
   Compiling cc v1.2.22
   Compiling zvariant v5.5.3
   Compiling elliptic-curve v0.13.8
   Compiling ppv-lite86 v0.2.21
   Compiling darling v0.20.11
   Compiling url v2.5.4
   Compiling prost-types v0.13.5
   Compiling blocking v1.6.1
   Compiling dbus-tokio v0.7.6
   Compiling tokio-util v0.7.15
   Compiling graphene-rs v0.20.9
   Compiling uuid v1.16.0
   Compiling rand_core v0.9.3
   Compiling nix v0.30.1
   Compiling nix v0.29.0
   Compiling futures v0.3.31
   Compiling gdk4-x11-sys v0.9.6
   Compiling gdk4-wayland-sys v0.9.6
   Compiling thiserror-impl v2.0.12
   Compiling async-trait v0.1.88
   Compiling polling v2.8.0
   Compiling xml-rs v0.8.26
   Compiling option-ext v0.2.0
   Compiling overload v0.1.1
   Compiling unicase v2.8.1
   Compiling multimap v0.10.0
   Compiling temp-dir v0.1.16
   Compiling hex v0.4.3
   Compiling gettext-sys v0.22.5
   Compiling serde-xml-rs v0.6.0
   Compiling prost-build v0.13.5
   Compiling mime_guess v2.0.5
   Compiling nu-ansi-term v0.46.0
   Compiling dirs-sys v0.5.0
   Compiling itertools v0.13.0
   Compiling bluer v0.17.3
   Compiling gsk4 v0.9.6
   Compiling rand_chacha v0.9.0
   Compiling tokio-stream v0.1.17
   Compiling strum_macros v0.26.4
   Compiling zbus_names v4.2.0
   Compiling custom_debug_derive v0.6.2
   Compiling matchers v0.1.0
   Compiling async-signal v0.2.11
   Compiling spin v0.9.8
   Compiling rfc6979 v0.4.0
   Compiling bluez-generated v0.4.0
   Compiling sharded-slab v0.1.7
   Compiling signature v2.2.0
   Compiling tracing-log v0.2.0
   Compiling thread_local v1.1.8
   Compiling libadwaita-sys v0.7.2
   Compiling gtk4-macros v0.9.5
   Compiling pin-project-internal v1.1.10
   Compiling powerfmt v0.2.0
   Compiling cpufeatures v0.2.17
   Compiling hashbrown v0.14.5
   Compiling pin-project v1.1.10
   Compiling sha2 v0.10.9
   Compiling dashmap v6.1.0
   Compiling deranged v0.4.0
   Compiling gtk4 v0.9.6
   Compiling tracing-subscriber v0.3.19
   Compiling ecdsa v0.16.9
   Compiling bluez-async v0.8.0
   Compiling flume v0.11.1
   Compiling custom_debug v0.6.2
   Compiling async-process v2.3.1
   Compiling strum v0.26.3
   Compiling zbus_macros v5.7.1
   Compiling rand v0.9.1
   Compiling rqs_lib v0.11.5 (https://github.com/nozwock/rquickshare.git?rev=17702edc9f8b0d1e67c50f125e03ca3f8c291f3c#17702edc)
   Compiling num-integer v0.1.46
   Compiling primeorder v0.13.6
   Compiling async-executor v1.13.2
   Compiling dbus-crossroads v0.5.2
   Compiling async-broadcast v0.7.2
   Compiling ordered-stream v0.2.0
   Compiling serde_repr v0.1.20
   Compiling num-derive v0.4.2
   Compiling fs-err v3.1.0
   Compiling if-addrs v0.10.2
   Compiling socket2 v0.4.10
   Compiling mime v0.3.17
   Compiling time-core v0.1.4
   Compiling macaddr v1.0.1
   Compiling num-conv v0.1.0
   Compiling c_linked_list v1.1.1
   Compiling glob v0.3.2
   Compiling time v0.3.41
   Compiling sys_metrics v0.2.7 (https://github.com/Martichou/sys_metrics#e5b324a1)
   Compiling get_if_addrs v0.5.3
error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/adapter.rs:250:26
    |
250 |                     self.call_method("SetDiscoveryFilter", (self.discovery_filter().await.into_dict(),)).await?;
    |                          ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `adapter::Adapter::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Adapter::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/adapter.rs:56
    |
 56 | impl Adapter {
...
267 |     dbus_default_interface!(INTERFACE);
    |     ---------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/adapter.rs:251:26
    |
251 |                     self.call_method("StartDiscovery", ()).await?;
    |                          ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `adapter::Adapter::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Adapter::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/adapter.rs:56
    |
 56 | impl Adapter {
...
267 |     dbus_default_interface!(INTERFACE);
    |     ---------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/adapter.rs:355:14
    |
355 |         self.call_method("RemoveDevice", ((path),)).await?;
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `adapter::Adapter::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Adapter::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/adapter.rs:56
    |
 56 | impl Adapter {
...
267 |     dbus_default_interface!(INTERFACE);
    |     ---------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/adv.rs:310:15
    |
310 |         proxy.method_call(MANAGER_INTERFACE, "RegisterAdvertisement", (name.clone(), PropMap::new())).await?;
    |               ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `dbus::nonblock::Proxy::<'a, C>::method_call`
   --> /build/packet-0.5.3-vendor/source-registry-0/dbus-0.9.7/src/nonblock.rs:537:35
    |
515 | impl<'a, T, C> Proxy<'a, C>
...
537 |     pub fn method_call<'i, 'm, R: ReadAll + 'static, A: AppendAll, I: Into<Interface<'i>>, M: Into<Member<'m>>>(&self, i: I, m: M, ...
    |                                   ^^^^^^^ required by this bound in `Proxy::<'a, C>::method_call`

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/agent.rs:469:15
    |
469 |         proxy.method_call(MANAGER_INTERFACE, "RegisterAgent", (name.clone(), capability)).await?;
    |               ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `dbus::nonblock::Proxy::<'a, C>::method_call`
   --> /build/packet-0.5.3-vendor/source-registry-0/dbus-0.9.7/src/nonblock.rs:537:35
    |
515 | impl<'a, T, C> Proxy<'a, C>
...
537 |     pub fn method_call<'i, 'm, R: ReadAll + 'static, A: AppendAll, I: Into<Interface<'i>>, M: Into<Member<'m>>>(&self, i: I, m: M, ...
    |                                   ^^^^^^^ required by this bound in `Proxy::<'a, C>::method_call`

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/agent.rs:489:19
    |
489 |             proxy.method_call(MANAGER_INTERFACE, "RequestDefaultAgent", (name.clone(),)).await?;
    |                   ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `dbus::nonblock::Proxy::<'a, C>::method_call`
   --> /build/packet-0.5.3-vendor/source-registry-0/dbus-0.9.7/src/nonblock.rs:537:35
    |
515 | impl<'a, T, C> Proxy<'a, C>
...
537 |     pub fn method_call<'i, 'm, R: ReadAll + 'static, A: AppendAll, I: Into<Interface<'i>>, M: Into<Member<'m>>>(&self, i: I, m: M, ...
    |                                   ^^^^^^^ required by this bound in `Proxy::<'a, C>::method_call`

error[E0277]: the trait bound `!: ReadAll` is not satisfied
    --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/gatt/local.rs:1353:15
     |
1353 |         proxy.method_call(MANAGER_INTERFACE, "RegisterApplication", (app_path.clone(), PropMap::new())).await?;
     |               ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
     |
     = help: the following other types implement trait `ReadAll`:
               ()
               (A,)
               (A, B)
               (A, B, C)
               (A, B, C, D)
               (A, B, C, D, E)
               (A, B, C, D, E, F)
               (A, B, C, D, E, F, G)
             and 33 others
     = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
     = help: you might have intended to use the type `()` here instead
note: required by a bound in `dbus::nonblock::Proxy::<'a, C>::method_call`
    --> /build/packet-0.5.3-vendor/source-registry-0/dbus-0.9.7/src/nonblock.rs:537:35
     |
 515 | impl<'a, T, C> Proxy<'a, C>
...
 537 |     pub fn method_call<'i, 'm, R: ReadAll + 'static, A: AppendAll, I: Into<Interface<'i>>, M: Into<Member<'m>>>(&self, i: I, m: M,...
     |                                   ^^^^^^^ required by this bound in `Proxy::<'a, C>::method_call`

error[E0277]: the trait bound `!: ReadAll` is not satisfied
    --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/gatt/local.rs:1441:14
     |
1441 |             .method_call(MANAGER_INTERFACE, "RegisterApplication", (profile_path.clone(), PropMap::new()))
     |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
     |
     = help: the following other types implement trait `ReadAll`:
               ()
               (A,)
               (A, B)
               (A, B, C)
               (A, B, C, D)
               (A, B, C, D, E)
               (A, B, C, D, E, F)
               (A, B, C, D, E, F, G)
             and 33 others
     = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
     = help: you might have intended to use the type `()` here instead
note: required by a bound in `dbus::nonblock::Proxy::<'a, C>::method_call`
    --> /build/packet-0.5.3-vendor/source-registry-0/dbus-0.9.7/src/nonblock.rs:537:35
     |
 515 | impl<'a, T, C> Proxy<'a, C>
...
 537 |     pub fn method_call<'i, 'm, R: ReadAll + 'static, A: AppendAll, I: Into<Interface<'i>>, M: Into<Member<'m>>>(&self, i: I, m: M,...
     |                                   ^^^^^^^ required by this bound in `Proxy::<'a, C>::method_call`

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/gatt/remote.rs:333:14
    |
333 |         self.call_method("WriteValue", (value, req.to_dict())).await?;
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `remote::Characteristic::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Characteristic::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/gatt/remote.rs:204
    |
204 | impl Characteristic {
...
447 |     dbus_default_interface!(CHARACTERISTIC_INTERFACE);
    |     ------------------------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/gatt/remote.rs:396:26
    |
396 |                     self.call_method("StartNotify", ()).await?;
    |                          ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `remote::Characteristic::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Characteristic::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/gatt/remote.rs:204
    |
204 | impl Characteristic {
...
447 |     dbus_default_interface!(CHARACTERISTIC_INTERFACE);
    |     ------------------------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/gatt/remote.rs:680:14
    |
680 |         self.call_method("WriteValue", (value, req.to_dict())).await?;
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `remote::Descriptor::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Descriptor::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/gatt/remote.rs:571
    |
571 | impl Descriptor {
...
652 |     dbus_default_interface!(DESCRIPTOR_INTERFACE);
    |     --------------------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/management.rs:38:14
    |
 38 |         self.call_method("AddNode", (uuid.as_bytes().to_vec(), opts)).await?;
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `Management::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Management::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/management.rs:28
    |
 28 | impl Management {
...
 57 |     dbus_default_interface!(INTERFACE);
    |     ---------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/network.rs:66:14
    |
 66 |         self.call_method("Join", (app_hnd.name.clone(), app_hnd.device_id.as_bytes().to_vec())).await?;
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `Network::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Network::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/network.rs:30
    |
 30 | impl Network {
...
113 |     dbus_default_interface!(INTERFACE);
    |     ---------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/node.rs:60:14
    |
 60 |         self.call_method("Publish", (path, model_id, options, data.to_vec())).await?;
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `Node::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Node::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/node.rs:31
    |
 31 | impl Node {
...
131 |     dbus_default_interface!(INTERFACE);
    |     ---------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/node.rs:80:14
    |
 80 |         self.call_method("Send", (path, destination, key_index, options, data.to_vec())).await?;
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `Node::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Node::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/node.rs:31
    |
 31 | impl Node {
...
131 |     dbus_default_interface!(INTERFACE);
    |     ---------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/node.rs:102:14
    |
102 |         self.call_method("DevKeySend", (path, destination, remote, net_index, options, data.to_vec())).await?;
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `Node::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Node::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/node.rs:31
    |
 31 | impl Node {
...
131 |     dbus_default_interface!(INTERFACE);
    |     ---------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/node.rs:121:14
    |
121 |         self.call_method("AddAppKey", (path, destination, app_key, net_index, update)).await?;
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:196
    |
196 | macro_rules! dbus_default_interface {
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `Node::call_method`
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/lib.rs:226:16
    |
223 |         async fn call_method<A, R>(&self, name: &str, args: A) -> crate::Result<R>
...
226 |             R: dbus::arg::ReadAll + std::fmt::Debug + 'static,
    |                ^^^^^^^^^^^^^^^^^^ required by this bound in `Node::call_method`
    |
   ::: /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/mesh/node.rs:31
    |
 31 | impl Node {
...
131 |     dbus_default_interface!(INTERFACE);
    |     ---------------------------------- in this macro invocation

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/monitor.rs:405:15
    |
405 |         proxy.method_call(MANAGER_INTERFACE, "RegisterMonitor", (root.clone(),)).await?;
    |               ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `dbus::nonblock::Proxy::<'a, C>::method_call`
   --> /build/packet-0.5.3-vendor/source-registry-0/dbus-0.9.7/src/nonblock.rs:537:35
    |
515 | impl<'a, T, C> Proxy<'a, C>
...
537 |     pub fn method_call<'i, 'm, R: ReadAll + 'static, A: AppendAll, I: Into<Interface<'i>>, M: Into<Member<'m>>>(&self, i: I, m: M, ...
    |                                   ^^^^^^^ required by this bound in `Proxy::<'a, C>::method_call`

error[E0277]: the trait bound `!: ReadAll` is not satisfied
   --> /build/packet-0.5.3-vendor/source-registry-0/bluer-0.17.3/src/rfcomm/profile.rs:347:14
    |
347 |             .method_call(
    |              ^^^^^^^^^^^ the trait `ReadAll` is not implemented for `!`
    |
    = help: the following other types implement trait `ReadAll`:
              ()
              (A,)
              (A, B)
              (A, B, C)
              (A, B, C, D)
              (A, B, C, D, E)
              (A, B, C, D, E, F)
              (A, B, C, D, E, F, G)
            and 33 others
    = note: this error might have been caused by changes to Rust's type-inference algorithm (see issue #148922 <https://github.com/rust-lang/rust/issues/148922> for more information)
    = help: you might have intended to use the type `()` here instead
note: required by a bound in `dbus::nonblock::Proxy::<'a, C>::method_call`
   --> /build/packet-0.5.3-vendor/source-registry-0/dbus-0.9.7/src/nonblock.rs:537:35
    |
515 | impl<'a, T, C> Proxy<'a, C>
...
537 |     pub fn method_call<'i, 'm, R: ReadAll + 'static, A: AppendAll, I: Into<Interface<'i>>, M: Into<Member<'m>>>(&self, i: I, m: M, ...
    |                                   ^^^^^^^ required by this bound in `Proxy::<'a, C>::method_call`

For more information about this error, try `rustc --explain E0277`.
error: could not compile `bluer` (lib) due to 19 previous errors
warning: build failed, waiting for other jobs to finish...
FAILED: [code=101] src/packet 
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/iqlnslasiklamy4r7i1wxm187b4z4lms-cargo-1.100.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/packet src/packet
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9-valve2, NixOS, 27.05 (Axolotl), 27.05.20261226.7ffb86c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/dd4i7zjinfv3vbdcsxz0lc7bvprxiwxf-source`

### Notify maintainers

@make-42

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
GitHub: https://github.com/NixOS/nixpkgs/issues/609753

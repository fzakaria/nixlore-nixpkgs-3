From: "gburd" <gburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hylki: init at 1.43.1
Date: Sat, 10 Oct 2026 02:54:04 +0000
Message-ID: <572329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572329
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010025404.BA5XScXhZwTv4Ka2jX5prxNUCBTP_VKdD9D_kAGYWVc@z>

## Things done

New package: [Hylki](https://hyprlab.co/hylki/), a GNOME-native email client
written in Rust against GTK4, libadwaita and relm4. AGPL-3.0.

Built from source rather than upstream's Fedora RPM or Flatpaks. Notes on the
derivation, since a few parts are not obvious:

- It is a plain `cargo` build despite the GNOME stack — there is no meson. Its
  `build.rs` calls `glib_build_tools::compile_resources` three times (icons,
  sender logos, notification sounds), which is why `glib` is in
  `nativeBuildInputs`.
- `wrapGAppsHook4` is required rather than cosmetic: without
  `GSETTINGS_SCHEMA_DIR` and the GIO module path the app aborts at startup.
- `preCheck` points `XDG_DATA_DIRS` at `shared-mime-info`. Two tests resolve
  attachment MIME types through the shared MIME database and otherwise see
  `application/octet-stream` where `application/pdf` is expected. With the
  database present the suite is clean rather than skipped: **665 passed, 0
  failed, 20 ignored upstream**.
- No `versionCheckHook`: `hylki` accepts no `--version`/`-v` (its only option
  parsing is GApplication's), so the hook has nothing to match. I tried it
  first and removed it rather than point it at `--help`, which would have
  asserted nothing.

`meta.platforms` is Linux only — upstream publishes no macOS artifact and the
stack targets the GNOME runtime.

This also adds a maintainer entry for `gburd` (me), and I have listed myself
as the package maintainer.

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: build on Linux
- [ ] For Linux: build on just created VM
- [x] Tested, as applicable:
  - the test suite runs as part of the build (665 pass)
  - `result/bin/hylki --help` prints its option list
  - `result/share/applications/co.hyprlab.Hylki.desktop` is installed
- [x] Tested compilation of all packages that depend on this change
  - new leaf package; nothing in nixpkgs takes it as an input
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](../blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572329
base-commit: f7c18d284a6bc9a47a9a6b476a52b2e4769e2aaa

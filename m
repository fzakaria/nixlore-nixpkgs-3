From: "gburd" <gburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hylki: init at 1.43.1
Date: Wed, 16 Dec 2026 20:33:49 +0000
Message-ID: <603398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603398
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `hylki`, a GNOME-native email client written in Rust against GTK4, libadwaita and relm4 (upstream: https://hyprlab.co/hylki/).

Built from source (not upstream's Fedora RPM or Flatpaks). A plain `rustPlatform.buildRustPackage` despite the GNOME stack, with a `build.rs` that compiles three gresource bundles (hence `glib` in `nativeBuildInputs`), `wrapGAppsHook4`, and a `preCheck` that points `XDG_DATA_DIRS` at `shared-mime-info` so two MIME-resolution tests pass. Test suite clean: 665 passed, 0 failed.

This supersedes #572329, which GitHub auto-closed and would not reopen after a branch rewrite. This PR addresses the review there:
- license corrected to `lib.licenses.agpl3Plus` (upstream Cargo.toml is AGPL-3.0-or-later) — thanks @GraysonTinker
- rebased on current master so CI runs on a fresh base — @chvp
- the commit carries the `Assisted-by` trailer per the AI contribution policy

### Things done
- Built on x86_64-linux.
- `nixfmt` clean.
- Package builds from source; test suite passes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603398
base-commit: fbdb82847988d84c24ea4412426b47b1e6c6cbcb

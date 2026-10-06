From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Tue, 06 Oct 2026 18:47:11 +0000
Message-ID: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006184711.9-rMvCMDPPBzgykhz5yh3Smgs1h_qg3N2053FhjYdwY@z>

Note: this PR replaces #570301, which could not be re-opened — the amend adding the `Assisted-by:` trailer (required by the AI policy) rewrote the head, and GitHub permanently refuses to re-open a closed PR whose branch was force-pushed. The full context is in #570301.

sendtokodi v0.10.0 re-architected the add-on around yt-dlp and added a **`system` yt-dlp source**: instead of vendoring yt-dlp, the add-on can now import a distribution-provided `yt_dlp`. This PR wires the packaged yt-dlp into that source.

The packaged 0.9.924 predates this rework: its patches no longer apply and it can no longer resolve many sites.

### Changes

- Bump to v0.11.3. Since 0.10.0 this includes the persistent playback history, downloads from the history list, DASH video-codec filtering, optional SponsorBlock support (disabled by default) and the codec-selection setting. No new runtime dependencies; the `addon.xml` requirements are unchanged.
- Drop the obsolete `use-yt-dlp-only.patch`.
- Wire the `system` source: expose the packaged yt-dlp and its challenge-solver scripts (`yt-dlp-ejs`) as `lib/yt_dlp` / `lib/yt_dlp_ejs` with `passthru.pythonPath = "lib"` (the `script.module.*` mechanism). The wiring is only installed when `ytdlp_source = "system"`.
- Default `ytdlp_source = "system"` and `deno_autodownload = false`, so the defaults work with no runtime downloads (the packaged yt-dlp carries the solver scripts and a baked-in Deno path, see #466381). Both settings are locked in the UI with `<enable>false</enable>`, since nixpkgs provides yt-dlp and Deno; they remain overridable at build time through the `settings` argument.
- Set the defaults with `yq`, passing ids and values through `strenv` and reading every default back, so a renamed or restructured setting fails the build.
- Add `passthru.updateScript` via nix-update (`addonUpdateScript` does not apply: the add-on is not distributed through mirrors.kodi.tv).

### Review changes

- `default.nix` now uses Nix indented strings and `lib.escapeShellArg`, and no longer interpolates setting ids/values into the yq expression itself.
- The `yt_dlp` / `yt_dlp_ejs` symlinks and `passthru.pythonPath` are gated on `settings.ytdlp_source == "system"`.
  - The `yt_dlp_ejs` link is intentionally not gated on `deno_autodownload`: while yt-dlp vendors `yt.solver.core.js` (plus the tiny `yt.solver.{deno,bun}.lib.js` NPM shims), it does not ship `yt.solver.lib.js`. `yt_dlp.extractor.youtube.jsc._builtin.ejs` gets the LIB script from the `yt_dlp_ejs` package when importable, and otherwise falls back to downloading it (`ScriptSource.WEB`, `remote_components = ejs:github`). The add-on itself never manages ejs.
- `core/deno_manager.py`: `_find_in_path()` now falls back to the packaged Deno, so the add-on-managed yt-dlp sources (`stable`/`nightly`) find a JavaScript runtime too. Kodi's wrapper does not set `PATH`, and upstream yt-dlp only runs `_determine_runtime_path(self._path, 'deno')` — the baked-in path is a nixpkgs patch that the add-on's own tarballs lack.
- `ytdlp_source`, `deno_autodownload` and the two Deno action buttons (`deno_select_version_action`, `deno_update_now_action`) are now read-only/disabled in Kodi's UI. The buttons install upstream Deno builds, which do not run on NixOS.

### Testing (x86_64-linux)

- `kodiPackages.sendtokodi` v0.11.3 builds on x86_64-linux (nixpkgs master, yt-dlp 2026.12.12); the build asserts that both defaults landed and that the `lib/` links are present.
- Upstream test suite for v0.11.3: 469 passed, 1 skipped (also re-run on the latest revision with the add-on patches applied).
- Latest revision (`91af733956c6`) checks in the built add-on: `settings.xml` carries `<enable>false</enable>` on `ytdlp_source`, `deno_autodownload`, `deno_select_version_action` and `deno_update_now_action`; `core/deno_manager._find_in_path()` returns the packaged Deno (and `get_ydl_opts(auto_download=False)` returns its path as `js_runtimes.deno.path`); `yt_dlp_ejs` is importable via `lib/`, and yt-dlp's vendored scripts include `yt.solver.core.js` but not `yt.solver.lib.js`.
- Earlier revision: headless end-to-end on v0.10.3 (`kodi.withPackages`, no Deno on `PATH`) resolved with the packaged yt-dlp — `Using system yt-dlp 2026.08.19` — and played DASH 1080p (H.264 + AAC), with no runtime downloads. The v0.11.x delta was verified with the build and upstream test suite above.
- The earlier interactive windowed check (settings dialog, PipeWire audio, full play-through) was on the 0.10.0 revision.

### References

- Upstream `system` source: sendtokodi [PR #185](https://github.com/firsttris/plugin.video.sendtokodi/pull/185) / [PR #186](https://github.com/firsttris/plugin.video.sendtokodi/pull/186) (by @zibaone).
- Deno was resolved centrally in yt-dlp: #466006 → #466381 (baked-in Deno path; #466014 rejected).
- Upstream changes since 0.9.924: [compare v0.9.924...v0.11.3](https://github.com/firsttris/plugin.video.sendtokodi/compare/v0.9.924...v0.11.3).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`. (Kodi add-on: no such binary files; runtime was exercised by the end-to-end test above.)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation/AI disclosure

Per the [automation/AI policy]: this change — package file, commit messages and this description — was developed with the assistance of an LLM-based tool (**Hermes Agent**, primary model `deepseek-v4.1-flash`). It was reviewed, tested and is submitted by me (@zibaone), who is responsible for it and can answer questions about it. Testing was scripted (headless Kodi, driven over JSON-RPC) and reproducible; scripts available on request. The commits carry an `Assisted-by:` trailer.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570970
base-commit: 93a9ed0a866099a230ed5146a5bb7d16fd5c9b14

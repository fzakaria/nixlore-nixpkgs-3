From: "Shelton786" <Shelton786@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 14 Nov 2026 02:57:00 +0000
Message-ID: <587941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941
X-GitHub-Login: Shelton786
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114025700.kbd9xiZlvAkGuvyUz_DwHNi0GIXaev-HcrQdrKayXw0@z>

## Description of changes

Adds `rhine-music`, a Qt 6 / QML desktop music player inspired by the Rhine Lab terminal interface from Arknights.

Homepage: https://github.com/MikeQu223/Rhine-Music-Database

The package builds upstream commit `f1eee7637690192bc87d1c84ce2962f605ce429f` from source using nixpkgs-provided Qt, Node.js, and FFmpeg.

It includes the desktop application, playback service, generated scene resources, and JavaScript music bridge. Both npm dependency sets use fixed hashes and are installed offline during the build.

This PR also adds `Booker786` to the maintainer list.

### Package scope

- Currently limited to `x86_64-linux`.
- Includes local music support and the built-in Siren provider.
- Does not preinstall third-party music provider plugins.
- FidelityFX/FSR3 and frame generation are disabled.
- Ordinary Vulkan and OpenGL rendering remain available.
- Provides a desktop entry and application icon.

### Validation

The migrated package was successfully built from this nixpkgs checkout:

```sh
NIXPKGS_ALLOW_UNFREE=1 nix-build -A rhine-music --cores 6
```

The build-time checks passed:

- Four CTest checks:
  - `qt_offline`
  - `qt_storage_regression`
  - `qt_playback_queue_regression`
  - `qt_transition_analysis_regression`
- Packaged-core layout validation.
- Local lyrics IPC checks, including 15 encoding fixtures.

The installed application's self-test also passed:

```sh
QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software \
  ./result/bin/RhineMusicDatabase --self-test
```

Also verified:

- `nix-build lib/tests/maintainers.nix`
- `nixfmt --check pkgs/by-name/rh/rhine-music/package.nix`
- `git diff --check`

I manually tested the preceding local recipe on NixOS with KDE Plasma / Wayland. Local music import, ordinary playback, and online music playback worked, and the graphical interface rendered correctly with Vulkan.

Interactive playback has not yet been repeated with the final `v1.3.25` nixpkgs build.

### Why this is a draft

#### Resource licensing and redistribution

The application source is MIT-licensed, but its resource bundle includes MiSans under a separate restrictive license. Upstream also documents converted fonts and asks distributors to verify the distribution scope of fonts, artwork, and models.

The package is marked unfree and has an empty `meta.hydraPlatforms`. These settings do not resolve the underlying redistribution questions. Clarification from upstream is still needed before this PR is ready for merge.

Feedback on the appropriate licensing and packaging treatment is welcome.

#### Playback crash during rapid track switching

Reported upstream: https://github.com/MikeQu223/Rhine-Music-Database/issues/39

Rapidly switching tracks during playback caused a SIGSEGV in `RhinePlaybackService` with the preceding local build.

The core dump shows an audio thread emitting `QAudioBufferOutput::audioBufferReceived()` while the main thread is destroying the previous `QMediaPlayer` through `AudioPlayer::releasePlayer()`.

This suggests a possible lifetime or synchronization issue, but the root cause has not been confirmed. No fix is included in this PR, and passing the offline tests does not establish that rapid track switching is safe.

#### Review and disclosure follow-up

Thanks to @Moraxyc for the detailed review. The latest revision addresses the suggestions to:

- Package the tagged release.
- Use `buildNpmPackage` and the standard testing hooks.
- Set the application release version through CMake.
- Install only the required third-party license and source metadata files.
- Match upstream's desktop entry and install all available icon sizes.
- Add an update script covering `bridgeDeps`.
- Correct the license and changelog metadata.

### AI assistance disclosure

The Nix packaging changes and this PR description were prepared with OpenCode using OpenAI GPT-6 Astra (`openai/gpt-6-astra`). The assistant also ran the build and validation commands reported above.

This PR remains a draft while I review the changes and follow up on resource licensing and the reported playback crash.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- [x] Built on `x86_64-linux`.
- [ ] Built on `aarch64-linux`.
- [ ] Built on `aarch64-darwin`.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Ran [Package tests] at `passthru.tests`.
- [ ] Ran [NixOS tests] in [nixos/tests].
- [x] Ran tests in [lib/tests]: `nix-build lib/tests/maintainers.nix`.
- [x] Checked the package expression with `nixfmt`.
- [x] Ran `git diff --check`.
- [x] Passed the package's build-time offline checks.
- [x] Passed the installed application's `--self-test`.
- [ ] Repeated interactive playback testing with the migrated nixpkgs package.
- [ ] [Nixpkgs Release Notes]: package update, when major or breaking. Not applicable to this new package.
- [ ] [NixOS Release Notes]: module addition. Not applicable.
- [ ] [NixOS Release Notes]: significant module update. Not applicable.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587941
base-commit: e1c18f85a073f1fd4ba16eb597ea741070586d36

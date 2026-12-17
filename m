From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] whisrs: 0.2.4 -> 0.3.2
Date: Thu, 17 Dec 2026 09:08:53 +0000
Message-ID: <603595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603595
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217090853.1upRa0-MDEKuOxZGe5Aow3A0teE_9HsZ5JBXBsY0Sj8@z>

Update whisrs from 0.2.4 to 0.3.2.

Changelog: https://github.com/y0sif/whisrs/releases/tag/v0.3.0, https://github.com/y0sif/whisrs/releases/tag/v0.3.1, https://github.com/y0sif/whisrs/releases/tag/v0.3.2

- No config migration. New optional keys: `[local-transcribe]` backend (offline Parakeet and Cohere Transcribe models), `[hotkeys] hold` for push-to-talk (keys or mouse buttons), and `[llm] reasoning_effort`.
- New CLI subcommand `whisrs hold start|stop|cancel` for compositor key bindings.
- The new `local-transcribe` feature (on by default) builds `whisrs-engine`, a worker that `whisrsd` starts from its own directory or `PATH`. Cargo installs it in `$out/bin` beside `whisrsd`.
- `remove_filler_words` with `language = "auto"` no longer removes the built-in English list.
- The upstream udev rule is now `contrib/70-whisrs.rules`. It is still not installed; NixOS users use `hardware.uinput.enable`.
- 0.3.1 removes OpenAI read-aloud ahead of the OpenAI shutdown on 2027-01-06; existing profiles still load and `whisrs setup` offers Groq, Deepgram or `tts-sidecar`.
- 0.3.1 moves the OpenAI defaults to `gpt-6-luna` (chat) and `gpt-transcribe` (file transcription). Explicit model choices are kept.
- 0.3.1 profiles can start and stop dedicated systemd or OpenRC user services (`systemctl` from `PATH`). Existing configurations keep their behavior.
- 0.3.2 adds optional live dictation drafts through IBus or Fcitx5 (off by default) and recovers Niri and X11 session details when started before the desktop session. Existing configuration files still work.

`nixos-uinput-setup.patch` is dropped: `whisrs setup` now shows the NixOS `hardware.uinput.enable` guidance itself (y0sif/whisrs#326). The systemd unit `substituteInPlace` still applies.

Tests: all cargo tests pass. `whisrs --version`, `whisrsd --version`, `whisrs-engine --version` print 0.3.2; `whisrs --help`, `whisrsd --help` and `whisrs-engine --help` work.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the update, the tests, and drafted this description. The commit has an `Assisted-by:` trailer.
- Built on platform (tested on x86_64-linux only):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/603595
base-commit: 28546d7e39c883b9d969f41bc57020a470838a56

From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bookorbit: 3.10.0 -> 3.13.0
Date: Wed, 09 Dec 2026 23:03:32 +0000
Message-ID: <600080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600080
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209230332.EPDIBZHZICa1cZm1hUj-huq87zC3yS8uk8qcITkG7EA@z>

Places where ffmpeg is used (AI generated)
Server (bookorbit wrapper)
- [server/src/config/config.ts#L84-L85](https://github.com/bookorbit/bookorbit/blob/v3.12.0/server/src/config/config.ts#L84-L85): defaults `ffmpegPath` and `ffprobePath` to the bare names `ffmpeg` and `ffprobe`, so they are looked up on`PATH`.
- [server/src/modules/metadata/extractors/audio.extractor.ts#L10-L11](https://github.com/bookorbit/bookorbit/blob/v3.12.0/server/src/modules/metadata/extractors/audio.extractor.ts#L10-L11): the same bare-name defaults, used for `ffprobe` metadata and chapter reads (lines 254 and 286) and for cover extraction via `ffmpeg` (line 306).
- [server/src/modules/file-write/formats/audio/audio-metadata-embedder.ts#L71](https://github.com/bookorbit/bookorbit/blob/v3.12.0/server/src/modules/file-write/formats/audio/audio-metadata-embedder.ts#L71): writes audio metadata with `ffmpeg`, and runs `ffprobe` at lines 202 and 255.
- [server/src/modules/file-write/formats/audio/ffmpeg-runner.ts#L43](https://github.com/bookorbit/bookorbit/blob/v3.12.0/server/src/modules/file-write/formats/audio/ffmpeg-runner.ts#L43): the `spawn` helper behind those writes.
- [server/src/modules/chapter-editor/chapter-pause.service.ts#L59](https://github.com/bookorbit/bookorbit/blob/v3.12.0/server/src/modules/chapter-editor/chapter-pause.service.ts#L59): runs `ffmpeg` for chapter pause and peak detection (line 90 too).
- [server/src/modules/cover/cover-slot-backfill.service.ts#L18](https://github.com/bookorbit/bookorbit/blob/v3.12.0/server/src/modules/cover/cover-slot-backfill.service.ts#L18): only a comment saying it spawns `ffmpeg`. The actual call is in `audio.extractor.ts`.

Read-aloud worker (bookorbit-read-aloud-worker wrapper)
- [workers/read-aloud/src/toolchain.ts#L9](https://github.com/bookorbit/bookorbit/blob/v3.12.0/workers/read-aloud/src/toolchain.ts#L9): the startup check that fails with `ffmpeg was not found on the PATH`.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/600080
base-commit: 1b62caec864ee16c72122f833b35e183cbc7e85e

From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ffmpeg_4: drop
Date: Sat, 19 Dec 2026 20:56:47 +0000
Message-ID: <604795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604795
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219205647.P_HPNpu68f5D27-5PZis14yr7zGAVsmcJxBmj3KAxCM@z>

closes https://github.com/NixOS/nixpkgs/issues/554358

`friction-graphics` is the last `ffmpeg_4` user left. Upstream hasn't cut a release with its FFmpeg 6 port yet, but they already tested it on macOS and it works as expected there. I also tested it on x86_64-linux: importing video and exporting to MP4, ProRes, WebM, PNG and TIFF all work, and the output matches the `ffmpeg_4` build where I compared them. So let's vendor the patch for now and proceed with the removal.

_(Quite a big patch, so I'd like opinions if we should fetch that commit from upstream instead. I decided to vendor it first since its an open PR from upstream author)_

For those testing: the package currently warns on launch that the ffmpeg version is not officially supported, but it is only a minor inconvenience. I decided not to touch that until upstream removes it.

I'm adding myself as maintainer to that package so we can drop the patch as soon as a release is cut, since its current maintainer hasn't replied to pings.

Thanks @Letgamer for tracking this removal, that was really helpful to know where to focus to move this forward.

Assisted-by: Claude Code (claude-opus-5-5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604795
base-commit: 693e2dc176506c86d6cb3a42305c2eeb2cea0d21

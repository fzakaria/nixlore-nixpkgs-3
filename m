From: "juanqp07" <juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] nori, nori-cli: init at 0.8.0
Date: Mon, 09 Nov 2026 19:16:50 +0000
Message-ID: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191650.G0pGVU-0AOcgYQNSVFmbToL1EcmIVMcVDpbdoMVT81s@z>

Adds two packages for [Nori](https://github.com/norifm/nori), a music player for Navidrome, Subsonic-compatible servers and YouTube Music:

- `nori`: the desktop app, repackaged from the official x86_64 Linux AppImage with `appimageTools.wrapType2`. The sign-in window needs the host WebKitGTK 4.1, so it's provided as an extra package.
- `nori-cli`: the terminal client, from the official x86_64 Linux release archive, run inside an FHS environment (WebKitGTK 4.1, ALSA, etc.).

Both use upstream's prebuilt binaries, so they declare `binaryNativeCode` as source provenance. Both also have `nix-update-script`.

I'm adding myself (`juanqp07`) to the maintainer list and plan to maintain both packages.

I've been using them in my personal NixOS config and they build on x86_64-linux in that repo's CI. I haven't run `nixpkgs-review` on this PR yet.

**AI disclosure:** I used ChatGPT (OpenAI GPT-6) to help write the initial package expressions; the commits carry an `Assisted-by: ChatGPT (OpenAI GPT-6)` trailer. I reviewed the code myself and will take care of any review feedback. This description was edited with help from Claude (Anthropic).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran nixpkgs-review on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585652
base-commit: 2ac66aafdb811fa20e713b913606efcb66430f65

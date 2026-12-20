From: "devfbe" <devfbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] brabbel: init at 0.2.4
Date: Sun, 20 Dec 2026 11:01:45 +0000
Message-ID: <605023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605023
X-GitHub-Login: devfbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220110145.FiaVLS02mfa5eZP54cmSx-V8UqkbqOrd1OZOh3Jca_c@z>

Brabbel is a small alternative Mumble client for the Linux Desktop completely written in Rust. It has - by choice - not the same features as the official mumble client has. For example it only supports PipeWire and Opus (Codec), but not Speex.

I created this Rust implementation for two reasons:
1) I wanted to create a lighweight mumble client with a better UX
2) I wanted to create a mumble client with less attack surface.  Writing a client in Rust with a reduced feature set seemed more reasonable to me instead of trying to get new look and feel into the C++ upstream.

It's GTK based and works well on Sway and GNOME (other desktops not tested, but they should do the job as well).

I battle tested the client with my mumble community and I think it's "ready for production" - so I would love to share it with the Nix community.

This is the second mumble client I'm maintaining, another mumble client is "Nomla" (Android) which I'm maintaining now for a longer time, so it's not just a "one shot" implementation and I'm planning to continuously maintain the implementation.

Homepage: https://github.com/devfbe/brabbel

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Assisted-by: Claude Code (Claude Opus 5.5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605023
base-commit: de4098769631b1b70fcdb81c9efa53a302ea7d3f

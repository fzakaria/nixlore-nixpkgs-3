From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] teamviewer: update, fix teamviewerd startup
Date: Mon, 14 Dec 2026 16:32:32 +0000
Message-ID: <602385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602385
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214163232.DikjUCmHKfLlb7TujmdS33NNwhddchxcbp2_B_qktnc@z>

## Things done
Since the update to 15.84.7 in #599381 (and the backports) the teamviewer daemon does not start up anymore.

This is because Teamviewer introduced a wrapper script `wrapstdc++` around their executeables. When `wrapProgram` renames the daemon launcher to `.teamviewerd-wrapped`, this script calls the non-existent executeable `_.teamviewerd-wrapped` (instead of the proper `_teamviewerd`). But we don't need that script anyways, so I removed it and wrapped the original executeables again, similar to how it was done previously.

In the process I also updated to current version 15.84.8.

Then, the build process was a bit strange, since teamviewer ships their own Qt6, but we still had `libsForQt5.wrapQtAppsHool` as a dependency. Now, that is streamlined and the actually needed dependencies are listed directly.
And I removed unnecessary qt/qml debug symbols. With those meassures I reduced closure size by 177.2 MiB + 130.3 MiB compared to the current branch.

More details in the commits and messages.

Also, I added a test that checks if the daemon start up correctly, so that such a regression can be catched automatically.

---
Notice: I used opencode with openai models in finding, testing and implementing these things. I carefully reviewed those and did testing on my own.

I tested teamviewer functionality on my laptop running GNOME under wayland, both giving support to another computer and receiving support. Both worked.

---

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602385
base-commit: da7a4d3b2a32465ec6f76b61a6a2f6df30fcd616

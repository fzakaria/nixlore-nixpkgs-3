From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 10 Aug 2025 13:34:56 +0000
Message-ID: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250810133456.Wq71FUfmcqRVeixQOHJ8MmpaVr0PkL3P1U77iywjUrI@z>

## Things done
The whole idea behind this pull request was to introduce another component of the Gazebo framework into `nixpkgs`, with the ultimate goal of having enough building blocks to eventually be able to build the actual Gazebo simulator. SDFormat is one of these components. Essentially, SDFormat is the spiritual successor to URDF. Development on URDF has effectively stalled—a situation that stems from a decision to include it in the standard Debian package repositories. From the perspective of ROS 2 developers, anything that ends up in the standard Debian repositories is effectively going there to die. Consequently, ROS 2 developers stopped contributing to the standard Debian repositories and shifted to using Ubuntu repositories instead, as they are subject to constant updates. Or something along those lines. Some ROS 2 developers still lament the fact that URDF can no longer truly be called a "Unified Robot Description Format"—for instance, it cannot represent delta robots. While this can be worked around—by using `ros_control`, for example—such an approach could be described as a "dirty hack." SDFormat handles this much more elegantly, as it allows for the representation of systems like delta robots directly within its own language definition.

However, I've added gz-tools plugin support, because I thought, it would be cool to have that and packaged sdformat, because it can be used as plugin for gz-tools. I... I just thought, it would be cool. That's all.
- gz-tools: plugin support
- sdformat: init and use case as gz-tools plugin

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/432526
base-commit: 223aadb239d01d0a70d4cf973a36c75215a9ddde

From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/matterjs-server: add matterPort and matterInterfaces options
Date: Wed, 30 Dec 2026 14:14:26 +0000
Message-ID: <609449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609449
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

matterjs-server allocates ephemeral ports for Matter traffic which can cause subtle issues related to firewalling/udp connection tracking, especially for sleepy end devices.

This PR adds configuration options to allow fixing the Matter port and opening the firewall.

Rationale: I had an Ikea remote which worked intermittently (mainly for a short while after commissioning). Ended up buying a new Thread capable stick to add an additional border router to my network. Turns out it was the firewall's connection tracking timing out all along.

[Upstream](https://github.com/matter-js/matterjs-server/blob/8e5c5ea482efa94053919495a03b6c133452ce6d/docs/os_requirements.md#stateful-firewalls-host-vm-hypervisor) has some documentation related to it.

## Review notes
- Upstream explicitly recommends against using a fixed Matter port (see linked documentation). I don't see the issue - rather, I wouldn't know how to handle the firewall situation otherwise. I don't feel changing conntrack timeouts (upstream fix) is right. Comments welcome.
- Changes and documentation were assisted by Opus, but thoroughly iterated on.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609449
base-commit: b499ae07238d17ca8c0eefe17a9b9e481fa2ecff

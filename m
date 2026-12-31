From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/{greetd,ly,lemurs}: start text login screens without waiting for other units
Date: Thu, 31 Dec 2026 13:57:04 +0000
Message-ID: <609838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609838
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231135704.F2PhJoYR1LT088k31rR0GIs09teeA3qr5vYOIl4WYvs@z>

greetd, ly and lemurs use `Type=idle` so that systemd does not print over their login screens. With this type, systemd delays them until all start jobs finish, for up to 5 seconds. On my laptop, `NetworkManager-wait-online.service` alone takes longer than that, so every boot waits the full 5 seconds for the login prompt.

Their units now use `Type=simple` and turn off systemd's status messages while the login manager runs. systemd documents [`SetShowStatus()`](https://www.freedesktop.org/software/systemd/man/latest/org.freedesktop.systemd1.html) for this purpose. In a VM with a start job that takes 9 seconds, the login screens of ly and lemurs now appear about 0.1 seconds after the service starts instead of 5 seconds.

greetd keeps `Type=idle` unless `useTextGreeter` is set. Automatic login also keeps it, in both greetd and ly. A graphical greeter or session can crash if it starts before the GPU driver has replaced simpledrm. In a VM where the driver loaded 2 seconds after greetd started, cage crashed with `Type=simple` but not with `Type=idle`. The delay does not rule the crash out, but it makes it less likely. I plan to address the crash in a separate PR.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609838
base-commit: 351c998819352386c88683884db6349fe7b52143

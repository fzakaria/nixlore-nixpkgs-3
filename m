From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/userborn: keep previous-userborn.json in passwordFilesLocation
Date: Sat, 21 Nov 2026 12:05:34 +0000
Message-ID: <591255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591255
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121120534.Gcd_EGIoCIsp5uAGzgF7RE0HgjGbtbgJmpboKB8SeRM@z>

userborn is ordered before `systemd-tmpfiles-setup-dev.service`, which
is ordered before `local-fs-pre.target`. `StateDirectory=userborn`
implies `RequiresMountsFor=/var/lib/userborn`, so with `/var` or
`/var/lib` on a separate mount, userborn is also ordered after that
mount. Mounts are ordered after `local-fs-pre.target`, so this creates
a loop:

```
var.mount
  after local-fs-pre.target
  after systemd-tmpfiles-setup-dev.service
  after userborn.service
  after var.mount
```

This PR moves `previous-userborn.json` from `/var/lib/userborn` to
`passwordFilesLocation` (`/etc` by default) and drops `StateDirectory`.
The legacy import then also uses that file as its marker.

Moving the import marker makes the legacy import run once more on systems
that already migrated, and during a switch it would then hit those
read-only files and fail. So we now unmount the password files before the
legacy import.

With mutable users, `previous-userborn.json` has to be moved by hand
before switching, the release note describes this.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/591255
base-commit: b68a34d8bbca77a4509ecd35a12fa2e8c5c49dac

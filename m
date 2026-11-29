From: "birkskyum" <birkskyum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] fastrpc: init at 1.0.10
Date: Sun, 29 Nov 2026 21:15:36 +0000
Message-ID: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129211536.zkYfApVd0lysZWo1qi6VUdoOjPEWW-ZYcS2tVz6SAqU@z>

Homepage: https://github.com/qualcomm/fastrpc

> Qualcomm FastRPC user-space libraries (`libcdsprpc`, `libadsprpc`, `libsdsprpc`), DSP RPC daemons (`cdsprpcd`, `adsprpcd`, `sdsprpcd`, `gdsprpcd`), udev/sysusers rules, and `fastrpc-healthcheck` / `fastrpc_test` tools for Hexagon DSPs and NPUs on Snapdragon Linux systems.

Adds Qualcomm's official `fastrpc` 1.0.9 package (`aarch64-linux`) and adds `birkskyum` to `maintainers/maintainer-list.nix` (same maintainer commit as #595058, which I will rebase once either merges).

Packaging notes:
- Patches `/bin/setfacl` in `files/60-fastrpc.rules` to `${lib.getExe' acl "setfacl"}`.
- Installs systemd units, udev rules, and sysusers config under `$out/lib/...` with `--sbindir=$out/bin` and `--with-config-base-dir=/run/current-system/sw/share/qcom`.
- Adds `$out/lib` to the `RUNPATH` of the daemons and tools in `postFixup` since they `dlopen` `lib*_default_listener.so.1` and `lib*dsprpc.so.1` without direct `DT_NEEDED` entries.

Packaging and PR preparation assisted by Antigravity (Gemini), reviewed by me, with `aarch64-linux` build verification via Nixpkgs CI.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595228
base-commit: bbaff839dd1fe0830f368fd2fdbb6eca3de6d048

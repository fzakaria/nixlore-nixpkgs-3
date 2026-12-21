From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.dddvb: install module through modules_install
Date: Mon, 21 Dec 2026 04:34:26 +0000
Message-ID: <605336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605336
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- before PR:
```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── updates
                ├── ddbridge
                │   ├── ddbridge.ko.xz
                │   └── octonet.ko.xz
                ├── dvb-core
                │   └── dvb-core.ko.xz
                └── frontends
                    ├── cxd2099.ko.xz
                    ├── cxd2843.ko.xz
                    ├── drxk.ko.xz
                    ├── lnbh25.ko.xz
                    ├── lnbp21.ko.xz
                    ├── mxl5xx.ko.xz
                    ├── stv0367dd.ko.xz
                    ├── stv090x.ko.xz
                    ├── stv0910.ko.xz
                    ├── stv6110x.ko.xz
                    ├── stv6111.ko.xz
                    ├── tda18212dd.ko.xz
                    └── tda18271c2dd.ko.xz

8 directories, 16 files
```
- after PR
```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── updates
                ├── ddbridge
                │   ├── ddbridge.ko.cer
                │   ├── ddbridge.ko.xz
                │   ├── octonet.ko.cer
                │   └── octonet.ko.xz
                ├── dvb-core
                │   ├── dvb-core.ko.cer
                │   └── dvb-core.ko.xz
                └── frontends
                    ├── cxd2099.ko.cer
                    ├── cxd2099.ko.xz
                    ├── cxd2843.ko.cer
                    ├── cxd2843.ko.xz
                    ├── drxk.ko.cer
                    ├── drxk.ko.xz
                    ├── lnbh25.ko.cer
                    ├── lnbh25.ko.xz
                    ├── lnbp21.ko.cer
                    ├── lnbp21.ko.xz
                    ├── mxl5xx.ko.cer
                    ├── mxl5xx.ko.xz
                    ├── stv0367dd.ko.cer
                    ├── stv0367dd.ko.xz
                    ├── stv090x.ko.cer
                    ├── stv090x.ko.xz
                    ├── stv0910.ko.cer
                    ├── stv0910.ko.xz
                    ├── stv6110x.ko.cer
                    ├── stv6110x.ko.xz
                    ├── stv6111.ko.cer
                    ├── stv6111.ko.xz
                    ├── tda18212dd.ko.cer
                    ├── tda18212dd.ko.xz
                    ├── tda18271c2dd.ko.cer
                    └── tda18271c2dd.ko.xz

8 directories, 32 files
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605336
base-commit: 6c48f5836af6c27a5860109665468d40fa4ea4d9

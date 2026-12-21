From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.linux-gpib: install module through modules_install
Date: Mon, 21 Dec 2026 02:27:04 +0000
Message-ID: <605317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605317
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Before PR
```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── gpib
                ├── agilent_82350b
                │   └── agilent_82350b.ko.xz
                ├── agilent_82357a
                │   └── agilent_82357a.ko.xz
                ├── cb7210
                │   └── cb7210.ko.xz
                ├── cec
                │   └── cec_gpib.ko.xz
                ├── common
                │   └── gpib_common.ko.xz
                ├── eastwood
                │   └── fluke_gpib.ko.xz
                ├── fmh_gpib
                │   └── fmh_gpib.ko.xz
                ├── hp_82335
                │   └── hp82335.ko.xz
                ├── hp_82341
                │   └── hp_82341.ko.xz
                ├── ines
                │   └── ines_gpib.ko.xz
                ├── lpvo_usb_gpib
                │   └── lpvo_usb_gpib.ko.xz
                ├── nec7210
                │   └── nec7210.ko.xz
                ├── ni_usb
                │   └── ni_usb_gpib.ko.xz
                ├── tms9914
                │   └── tms9914.ko.xz
                ├── tnt4882
                │   └── tnt4882.ko.xz
                └── xyphro
                    └── xyphro_ugc.ko.xz

21 directories, 16 files
```
- After PR
```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── gpib
                ├── agilent_82350b
                │   ├── agilent_82350b.ko.cer
                │   └── agilent_82350b.ko.xz
                ├── agilent_82357a
                │   ├── agilent_82357a.ko.cer
                │   └── agilent_82357a.ko.xz
                ├── cb7210
                │   ├── cb7210.ko.cer
                │   └── cb7210.ko.xz
                ├── cec
                │   ├── cec_gpib.ko.cer
                │   └── cec_gpib.ko.xz
                ├── common
                │   ├── gpib_common.ko.cer
                │   └── gpib_common.ko.xz
                ├── eastwood
                │   ├── fluke_gpib.ko.cer
                │   └── fluke_gpib.ko.xz
                ├── fmh_gpib
                │   ├── fmh_gpib.ko.cer
                │   └── fmh_gpib.ko.xz
                ├── hp_82335
                │   ├── hp82335.ko.cer
                │   └── hp82335.ko.xz
                ├── hp_82341
                │   ├── hp_82341.ko.cer
                │   └── hp_82341.ko.xz
                ├── ines
                │   ├── ines_gpib.ko.cer
                │   └── ines_gpib.ko.xz
                ├── lpvo_usb_gpib
                │   ├── lpvo_usb_gpib.ko.cer
                │   └── lpvo_usb_gpib.ko.xz
                ├── nec7210
                │   ├── nec7210.ko.cer
                │   └── nec7210.ko.xz
                ├── ni_usb
                │   ├── ni_usb_gpib.ko.cer
                │   └── ni_usb_gpib.ko.xz
                ├── tms9914
                │   ├── tms9914.ko.cer
                │   └── tms9914.ko.xz
                ├── tnt4882
                │   ├── tnt4882.ko.cer
                │   └── tnt4882.ko.xz
                └── xyphro
                    ├── xyphro_ugc.ko.cer
                    └── xyphro_ugc.ko.xz

21 directories, 32 files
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605317
base-commit: 82572994f2fcdc4f9e5b75a6c582e6a289039db0

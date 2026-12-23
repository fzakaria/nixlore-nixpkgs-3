From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wsdd: add systemd-python for socket activation
Date: Wed, 23 Dec 2026 21:16:01 +0000
Message-ID: <606637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606637
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223211601.mhHMnhOrcTLNMQrVITTTW4ReJuyDXzXlKBK_Fb4hroQ@z>

`wsdd` uses a socket passed by systemd only if it can import the `systemd.daemon` module from `systemd-python`. Otherwise it silently ignores the socket, and clients that connect to it never get an answer.

https://github.com/christgau/wsdd/blob/c242f1bf52d78a4c4a731d918c8a556e1f485613/src/wsdd.py#L45-L49
https://github.com/christgau/wsdd/blob/c242f1bf52d78a4c4a731d918c8a556e1f485613/src/wsdd.py#L2111-L2116

### Testing

Start `wsdd` under `systemd-socket-activate` and query the socket:
```shell
systemd-socket-activate -l @wsdd ./result/bin/wsdd --no-host --discovery &
echo list | socat -t 5 - ABSTRACT-CONNECT:wsdd
```
With this change, `socat` prints any hosts wsdd has found so far, followed by a line containing only `.`. Without it, `socat` prints nothing and exits after the 5-second timeout.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606637
base-commit: 96d5a6433cddcd747cb2ab40916a60fd0e32e2f5

From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] microsoft-edge,google-chrome,chromium: specify meta.cpeParts
Date: Mon, 28 Sep 2026 22:13:31 +0000
Message-ID: <568040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568040
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260928221331.FmJbcTrnMr1dOhYZwK5abmMGME8fEnjH4BpsDJ6g7Kk@z>

Based on my querying of the NIST CPE and CVE databases, Chrome and Chromium appear to simply share a common CPE. I've tried to find out whether they ever used variants to distinguish between Chromium and Chrome, but that does not appear to be the case.
Microsoft apparently uses `edge_chromium` because they historically had to distinguish between the new Chromium-based Edge and the older non-Chromium Edge.

Example invocations:
```shell
$ nix-instantiate --eval -A google-chrome.meta.identifiers.cpe
"cpe:2.3:a:google:chrome:154.0.8037.57:*:*:*:*:*:*:*"
$ nix-instantiate --eval -A chromium.meta.identifiers.cpe
"cpe:2.3:a:google:chrome:154.0.8037.57:*:*:*:*:*:*:*"
$ nix-instantiate --eval -A microsoft-edge.meta.identifiers.cpe
"cpe:2.3:a:microsoft:edge_chromium:154.0.4258.37:*:*:*:*:*:*:*"
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568040
base-commit: de33c57163459cdc17394afc93fd13e84bc7dbb8

From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] telegram-desktop, _64gram: restore menu bar icons on macOS 27
Date: Sat, 12 Dec 2026 14:24:26 +0000
Message-ID: <601371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601371
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212142426.K_wTX7GU-c0ut5XaWw1Np6PhqY-LzyJ-zfSmgiJunsg@z>

[NixOS/nixpkgs#571894](https://github.com/NixOS/nixpkgs/issues/571894#issuecomment-6899249085) · [Qt `qt.conf`](https://doc.qt.io/qt-6/qt-conf.html)
```diff
- Contents/MacOS/<program>  →  .<program>-wrapped
+ Contents/MacOS/<program>
+ Contents/Resources/qt.conf
+ bin/<program>  →  Contents/MacOS/<program>
```
**64Gram 1.2.15 · Qt 6.12.1 · macOS 27.2.1 (26B131) · arm64**

| Launch Services | 66553f8044af | 837d666c6be5 |
| --- | ---: | ---: |
| `NSStatusBarWindow` (pt) | 30x0 | 30x33 |
| `NSStatusBarButton.visibleRect` (pt) | 0x0 | 30x33 |
| `NSStatusBarButton.image.size` (pt) | 22x22 | 22x22 |
| `MenuBarAgent` · `process has mismatched pid version` | 4 | 0 |
| `MenuBarAgent` · `Variant[Presentation]` · `Client process connected` | 0 | 1 |
```bash
pkg=$(nix build --no-link --print-out-paths -f . _64gram)
profile=$(mktemp -d)
open -n -g "$pkg/Applications/64Gram.app" --args -noupdate -workdir "$profile"
```
Assisted-by: OpenAI Codex (GPT-6) — patch, test harness, PR formatting

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin (`_64gram` 1.2.15, `withWebkit = true` / `false`)
- [x] `_64gram` · `open -n -g …/64Gram.app` · `bin/64Gram` · `-quit`
- [x] `telegram-desktop` 7.5.3 · `aarch64-darwin` · `nix-instantiate --eval` only
- [x] `x86_64-linux`, `aarch64-linux` · `telegram-desktop`, `_64gram` · `withWebkit = true` / `false` · 8/8 identical drvPaths
- [x] `nixfmt --check` · `git diff --check`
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601371
base-commit: 5b22a86ea28a0b081f10787a6248252075c358c3

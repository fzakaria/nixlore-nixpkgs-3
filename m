From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] treewide: fix dead homepages
Date: Tue, 29 Dec 2026 04:37:51 +0000
Message-ID: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229043751.o-M2En_18mCInuik1qfWWPBSazlVeg6RhB6bHhF3hn8@z>

Fix remaining dead or incorrect homepage metadata from #565116.

## Validation

```ShellSession
$ nix-instantiate --eval --strict --json --expr 'let p = import ./. {}; in { gyp = p.python3Packages.gyp.meta.homepage or null; glibmm = p.glibmm_2_68.meta.homepage or null; omegat = p.omegat.meta.homepage or null; repoze-who = p.python3Packages."repoze-who".meta.homepage or null; }'
{"glibmm":"https://gitlab.gnome.org/GNOME/glibmm","gyp":"https://chromium.googlesource.com/external/gyp","omegat":"https://sourceforge.net/projects/omegat/","repoze-who":"https://github.com/repoze/repoze.who"}
$ nixfmt --check $(git diff --name-only master...HEAD -- '*.nix')
$ nix-instantiate --parse $(git diff --name-only master...HEAD -- '*.nix') >/dev/null
```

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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

AI disclosure: pi (DeepSeek V4.1 Flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608802
base-commit: 3ddf41a65d99f43e62601d69ff5b4fccec65e1b8

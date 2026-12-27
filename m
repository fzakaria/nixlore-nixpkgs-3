From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] giac: avoid emptying out test scripts
Date: Sun, 27 Dec 2026 19:39:45 +0000
Message-ID: <608187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608187
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227193945.G18lm2Puy9PkC80Fa-34uJKHQE83v-5JCAZADEbTAsQ@z>

Hopefully fixes flaky builds on darwin, e.g. https://hydra.nixos.org/build/358814045

My guess is that the test driver/the shell do not like it when you try to execute a completely empty file. (This may be a bug in Bash/an issue with macOS itself?! Possibly related: https://github.com/NixOS/nixpkgs/pull/565511)

I unfortunately do not have a darwin machine to test.

I wrote (well, had an LLM write) a Python script to go over the builds of giac 2.0.0-19 by Hydra within the last ~7 months (by sifting through [giac.aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/giac.aarch64-darwin) and [sage.aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/sage.aarch64-darwin) on the nixpkgs/unstable and nixpkgs/staging-next jobsets) to see how often these empty/stubbed out tests were throwing failures.

That produced the following table:

giac 2.0.0-19 on aarch64-darwin, nixpkgs unstable + staging-next
| Hydra build | status |
|---|---|
| https://hydra.nixos.org/build/358814045 | stub crash: chk_fhan2, chk_fhan9 |
| https://hydra.nixos.org/build/357756642 | ok |
| https://hydra.nixos.org/build/354269480 | ok |
| https://hydra.nixos.org/build/351946690 | ok |
| https://hydra.nixos.org/build/350191057 | tests passed, failure not in log |
| https://hydra.nixos.org/build/348892151 | ok |
| https://hydra.nixos.org/build/346820054 | ok |
| https://hydra.nixos.org/build/344822028 | ok |
| https://hydra.nixos.org/build/342982627 | ok |
| https://hydra.nixos.org/build/342428541 | tests passed, failure not in log |
| https://hydra.nixos.org/build/341531167 | stub crash: chk_fhan4 |
| https://hydra.nixos.org/build/341534195 | ok |
| https://hydra.nixos.org/build/341093309 | ok |
| https://hydra.nixos.org/build/340733231 | ok |
| https://hydra.nixos.org/build/340231066 | ok |
| https://hydra.nixos.org/build/338988839 | ok |
| https://hydra.nixos.org/build/338427920 | ok |
| https://hydra.nixos.org/build/338011161 | ok |
| https://hydra.nixos.org/build/334131483 | ok |
| https://hydra.nixos.org/build/330615416 | ok |
| https://hydra.nixos.org/build/331426591 | stub crash: chk_fhan2, chk_fhan4 |

That's 3 times out of 21 where a giac build failed because a test script that got emptied out threw `../config/test-driver: line 124: <pid> Segmentation fault: 11     "$@" >> "$log_file" 2>&1`. Which is not nothing. None of the other 26 tests ever led to a failed build in the above sample.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/608187
base-commit: 2f3869592ffa44ab22cd9221b585f05085c68baa

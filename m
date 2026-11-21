From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.i3ipc: raise test timeout on darwin
Date: Sat, 21 Nov 2026 05:04:45 +0000
Message-ID: <591159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591159
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121050445.l5qMGx7PX-n-7bYHw09SNw6cR7HatU4qdmaJowSW_24@z>

## Problem

`pytest.ini` sets a test timeout of five seconds.
On Darwin, the setup with Xvfb and i3 alone can occasionally take longer. As a result, individual asynchronous tests sporadically run into the timeout.

Affected are, among others:

* `test_event_exceptions`
* `test_get_marks`

The failures occur intermittently on Hydra: builds fail, while other builds of the same package succeed. The problem could also be reproduced locally.

Disabling a single test would not be a reliable solution, since other tests could then fail on the same timeout.

## Change

Raise the test timeout on Darwin to 30 seconds.
The change applies to Darwin only and sets `--timeout=30`.
No tests are disabled. Only the time available for running them is increased.

## Tests

Built successfully:

* Python 3.13: three times
* Python 3.14: once

All four test runs each ended with:
`22 passed`

## Impact

Affected dependent packages are, among others:

* `i3a`
* `kitti3`
* `i3-balance-workspace`
* `sway-inactive-windows-transparency`

Example of a failed Hydra build: [354280892](https://hydra.nixos.org/build/354280892).

ZHF: #584347

## AI assistance

Claude Code (Claude Opus 5.5) assisted with debugging, analysing the Hydra logs, developing the patch and the test builds. I reviewed and understood the changes myself. The commit contains an `Assisted-by` trailer. This description was written by me in German and machine-translated; the original is included below.

Original (German)
**Problem**
Die `pytest.ini` setzt ein Test-Timeout von fünf Sekunden.
Auf Darwin kann bereits das Setup mit Xvfb und i3 gelegentlich länger dauern. Dadurch laufen einzelne asynchrone Tests sporadisch in das Timeout.
Betroffen sind unter anderem:

* `test_event_exceptions`
* `test_get_marks`

Die Fehler treten auf Hydra wechselnd auf: Builds schlagen fehl, während andere Builds desselben Pakets erfolgreich sind. Das Problem ließ sich auch lokal reproduzieren.
Das Abschalten eines einzelnen Tests wäre keine zuverlässige Lösung, da anschließend andere Tests am gleichen Timeout scheitern könnten.

**Änderung**
Das Test-Timeout auf Darwin auf 30 Sekunden erhöhen.
Die Änderung erfolgt ausschließlich auf Darwin und setzt `--timeout=30`.
Es werden keine Tests deaktiviert. Lediglich die verfügbare Zeit für ihre Ausführung wird erhöht.

**Tests**
Erfolgreich gebaut:

* Python 3.13: dreimal
* Python 3.14: einmal

Alle vier Testläufe endeten jeweils mit:
`22 passed`

**Auswirkungen**
Betroffene abhängige Pakete sind unter anderem:

* `i3a`
* `kitti3`
* `i3-balance-workspace`
* `sway-inactive-windows-transparency`

Beispiel eines fehlgeschlagenen Hydra-Builds: 354280892.

**KI-Unterstützung**
Claude Code (Claude Opus 5.5) hat bei der Fehlersuche, der Analyse der Hydra-Logs, der Entwicklung des Patches und den Test-Builds unterstützt. Ich habe die Änderungen selbst überprüft und verstanden. Der Commit enthält einen `Assisted-by`-Trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591159
base-commit: 515ad50cabb3d6ec4a34021bc17bcd71178632e9

From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ronn: update gems (mustache 1.1.1 -> 1.1.3)
Date: Tue, 15 Dec 2026 15:56:14 +0000
Message-ID: <602826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602826
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215155614.G08QXA7O56tJE92rSfQ_B2H5vmYRBTqe0P_e7k3LQ2s@z>

The presence of a Gemfile with a CVE can trigger automated security scanners, causing local copies of nixpkgs to alarm.

Bumping to a version that clears the CVE.

Part of #351833
CVE-2026-130001 (`mustache` 1.1.1 -> 1.1.3)

Assisted-by: Google Gemini 4

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`./result/bin/ronn --version` -> `ronn v0.10.1 (Ronn-NG)`)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`. (`nix-build -A ronn.tests.reproducible-html-manpage`)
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `0e087f96fb764e12067beaa584d82938ca1cff99`

---
### `x86_64-linux`

  ⏩ 5 packages marked as broken and skipped:

- local-ai
- python313Packages.txtai
- python314Packages.crawl4ai
- python313Packages.crawl4ai
- python314Packages.txtai

  ❌ 29 packages failed to build:

- calibre-no-speech
- calibre
- aider-chat-with-help
- aider-chat-full
- jogger
- headroom
- planetblupi
- open-webui
- convertx
- paperless-ngx
- python313Packages.langchain-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.piper-phonemize
- python313Packages.sentence-transformers
- python314Packages.daft
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python313Packages.daft
- python314Packages.manifest-ml
- python314Packages.piper-phonemize
- python314Packages.sentence-transformers
- python314Packages.llm-sentence-transformers
- python313Packages.llama-index-embeddings-huggingface
- unbook
- scap-security-guide
- zram-generator
- vectorcode
- vimPlugins.vectorcode-nvim

 All 29 failed builds were triaged and unrelated to ronn: zram-generator (Rust checkPhase host kernel / glibc _dl_get_origin before ronn runs), planetblupi (parallel CMake msgmerge .pot race), python3.{13,14}-piper-phonemize (pre-existing metadata version mismatch), and transitive espeak-ng dependents (sentence-transformers x18, calibre x4, jogger, openscap, ocrmypdf).

  ✅ 80 packages built:

- alttab
- actionlint
- arcan
- arcan-wrapped
- arcan-all-wrapped
- asn
- atinout
- automirror
- bash-preexec
- bats
- blogc
- bupstash
- cached-nix-shell
- astroid
- cargo-update
- cat9-wrapped
- chatgpt
- chickenPackages_5.chickenEggs.espeak
- chickenPackages_6.chickenEggs.espeak
- cpcfs
- crypt4gh
- durden-wrapped
- dwarfs
- ekho
- emacspeak
- enroot
- espeak (espeak-ng)
- espeakup
- flock
- focus-stack
- gearlever
- geteltorito
- git-identity
- google-guest-agent
- google-guest-configs
- gruut
- gruut-ipa (python314Packages.gruut-ipa)
- ipcalc
- ipp-usb
- klavaro
- kloak
- linux-router
- linux-router-without-wifi
- linux-wifi-hotspot
- mob
- ocserv
- packcc
- locate-dominating-file
- phonemizer
- piper-phonemize
- piper-tts
- pipeworld-wrapped
- prio-wrapped
- alpaca
- python313Packages.crypt4gh
- python313Packages.espeak-phonemizer
- python313Packages.gruut
- python313Packages.gruut-ipa
- python313Packages.misaki
- python313Packages.phonemizer
- python314Packages.crypt4gh
- python314Packages.espeak-phonemizer
- python314Packages.gruut
- python314Packages.misaki
- python314Packages.phonemizer
- ronn
- python313Packages.kokoro
- python314Packages.kokoro
- roundup
- sycl-info
- termimage
- speechd
- sbomnix
- vulnix
- tts
- wyoming-piper
- zerotierone
- xarcan
- zmx
- windmill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602826
base-commit: 1417b54b9c5f208fb6c5a8c08f80984f29416759
